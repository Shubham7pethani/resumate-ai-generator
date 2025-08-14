#!/bin/bash

# Resumate Deployment Script
# This script handles the deployment of the Resumate application

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
APP_NAME="resumate"
DOCKER_COMPOSE_FILE="docker-compose.yml"
ENV_FILE=".env"

# Functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

check_requirements() {
    log_info "Checking deployment requirements..."
    
    # Check if Docker is installed
    if ! command -v docker &> /dev/null; then
        log_error "Docker is not installed. Please install Docker first."
        exit 1
    fi
    
    # Check if Docker Compose is installed
    if ! command -v docker-compose &> /dev/null; then
        log_error "Docker Compose is not installed. Please install Docker Compose first."
        exit 1
    fi
    
    # Check if .env file exists
    if [ ! -f "$ENV_FILE" ]; then
        log_error ".env file not found. Please copy .env.example to .env and configure it."
        exit 1
    fi
    
    log_success "All requirements met!"
}

validate_env() {
    log_info "Validating environment variables..."
    
    # Required environment variables
    required_vars=(
        "CLERK_SECRET_KEY"
        "NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY"
        "GITHUB_CLIENT_ID"
        "GITHUB_CLIENT_SECRET"
        "LINKEDIN_CLIENT_ID"
        "LINKEDIN_CLIENT_SECRET"
        "HUGGING_FACE_API_KEY"
        "JWT_SECRET"
    )
    
    missing_vars=()
    
    for var in "${required_vars[@]}"; do
        if ! grep -q "^${var}=" "$ENV_FILE" || grep -q "^${var}=$" "$ENV_FILE" || grep -q "^${var}=your_" "$ENV_FILE"; then
            missing_vars+=("$var")
        fi
    done
    
    if [ ${#missing_vars[@]} -ne 0 ]; then
        log_error "Missing or incomplete environment variables:"
        for var in "${missing_vars[@]}"; do
            echo "  - $var"
        done
        log_error "Please configure these variables in your .env file."
        exit 1
    fi
    
    log_success "Environment variables validated!"
}

build_images() {
    log_info "Building Docker images..."
    
    docker-compose -f "$DOCKER_COMPOSE_FILE" build --no-cache
    
    log_success "Docker images built successfully!"
}

start_services() {
    log_info "Starting services..."
    
    # Start services in detached mode
    docker-compose -f "$DOCKER_COMPOSE_FILE" up -d
    
    log_success "Services started successfully!"
}

stop_services() {
    log_info "Stopping services..."
    
    docker-compose -f "$DOCKER_COMPOSE_FILE" down
    
    log_success "Services stopped successfully!"
}

restart_services() {
    log_info "Restarting services..."
    
    stop_services
    start_services
    
    log_success "Services restarted successfully!"
}

check_health() {
    log_info "Checking service health..."
    
    # Wait for services to start
    sleep 10
    
    # Check backend health
    if curl -f http://localhost:5000/health > /dev/null 2>&1; then
        log_success "Backend is healthy!"
    else
        log_warning "Backend health check failed. It might still be starting up."
    fi
    
    # Check frontend health
    if curl -f http://localhost:3000 > /dev/null 2>&1; then
        log_success "Frontend is healthy!"
    else
        log_warning "Frontend health check failed. It might still be starting up."
    fi
    
    # Check database connection
    if docker-compose exec -T mongodb mongosh --eval "db.adminCommand('ping')" > /dev/null 2>&1; then
        log_success "Database is healthy!"
    else
        log_warning "Database health check failed."
    fi
}

show_logs() {
    local service=$1
    if [ -z "$service" ]; then
        docker-compose -f "$DOCKER_COMPOSE_FILE" logs -f
    else
        docker-compose -f "$DOCKER_COMPOSE_FILE" logs -f "$service"
    fi
}

show_status() {
    log_info "Service status:"
    docker-compose -f "$DOCKER_COMPOSE_FILE" ps
}

cleanup() {
    log_info "Cleaning up..."
    
    # Stop and remove containers
    docker-compose -f "$DOCKER_COMPOSE_FILE" down -v
    
    # Remove unused images
    docker image prune -f
    
    log_success "Cleanup completed!"
}

backup_data() {
    log_info "Creating data backup..."
    
    # Create backup directory
    backup_dir="backups/$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$backup_dir"
    
    # Backup MongoDB data
    docker-compose exec -T mongodb mongodump --out /tmp/backup
    docker cp $(docker-compose ps -q mongodb):/tmp/backup "$backup_dir/mongodb"
    
    log_success "Data backup created at $backup_dir"
}

show_help() {
    echo "Resumate Deployment Script"
    echo ""
    echo "Usage: $0 [COMMAND]"
    echo ""
    echo "Commands:"
    echo "  deploy      - Full deployment (build, start, health check)"
    echo "  build       - Build Docker images"
    echo "  start       - Start services"
    echo "  stop        - Stop services"
    echo "  restart     - Restart services"
    echo "  status      - Show service status"
    echo "  health      - Check service health"
    echo "  logs [svc]  - Show logs (optionally for specific service)"
    echo "  backup      - Create data backup"
    echo "  cleanup     - Stop services and cleanup"
    echo "  help        - Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 deploy           # Full deployment"
    echo "  $0 logs backend     # Show backend logs"
    echo "  $0 restart          # Restart all services"
}

# Main script logic
case "${1:-deploy}" in
    "deploy")
        log_info "Starting full deployment of $APP_NAME..."
        check_requirements
        validate_env
        build_images
        start_services
        check_health
        show_status
        log_success "Deployment completed! Access the application at http://localhost:3000"
        ;;
    "build")
        check_requirements
        build_images
        ;;
    "start")
        check_requirements
        start_services
        ;;
    "stop")
        stop_services
        ;;
    "restart")
        restart_services
        ;;
    "status")
        show_status
        ;;
    "health")
        check_health
        ;;
    "logs")
        show_logs "$2"
        ;;
    "backup")
        backup_data
        ;;
    "cleanup")
        cleanup
        ;;
    "help"|"-h"|"--help")
        show_help
        ;;
    *)
        log_error "Unknown command: $1"
        show_help
        exit 1
        ;;
esac