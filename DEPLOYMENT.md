# Resumate Deployment Guide

This guide covers how to deploy the Resumate application in various environments.

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Environment Configuration](#environment-configuration)
3. [Local Development](#local-development)
4. [Docker Deployment](#docker-deployment)
5. [Production Deployment](#production-deployment)
6. [Monitoring and Maintenance](#monitoring-and-maintenance)
7. [Troubleshooting](#troubleshooting)

## Prerequisites

### Required Software

- **Node.js** (v18 or higher)
- **npm** or **yarn**
- **Docker** and **Docker Compose**
- **MongoDB** (if not using Docker)
- **Git**

### Required Accounts and API Keys

1. **Clerk Account** - For authentication

   - Sign up at [clerk.dev](https://clerk.dev)
   - Create a new application
   - Get your publishable and secret keys

2. **GitHub OAuth App** - For GitHub integration

   - Go to GitHub Settings > Developer settings > OAuth Apps
   - Create a new OAuth App
   - Set Authorization callback URL to: `http://localhost:5000/api/github/callback`

3. **LinkedIn OAuth App** - For LinkedIn integration

   - Go to [LinkedIn Developer Portal](https://developer.linkedin.com)
   - Create a new app
   - Add redirect URL: `http://localhost:5000/api/linkedin/callback`

4. **Hugging Face Account** - For AI resume generation
   - Sign up at [huggingface.co](https://huggingface.co)
   - Generate an API token in your settings

## Environment Configuration

1. Copy the environment template:

   ```bash
   cp .env.example .env
   ```

2. Fill in your actual values in `.env`:

   ```env
   # Clerk Authentication
   NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY=pk_test_your_key_here
   CLERK_SECRET_KEY=sk_test_your_key_here

   # GitHub OAuth
   GITHUB_CLIENT_ID=your_github_client_id
   GITHUB_CLIENT_SECRET=your_github_client_secret

   # LinkedIn OAuth
   LINKEDIN_CLIENT_ID=your_linkedin_client_id
   LINKEDIN_CLIENT_SECRET=your_linkedin_client_secret

   # Hugging Face AI
   HUGGING_FACE_API_KEY=your_hugging_face_token

   # Security
   JWT_SECRET=your_super_secure_32_character_secret

   # Database
   MONGODB_URI=mongodb://localhost:27017/resumate
   ```

## Local Development

### Option 1: Manual Setup

1. **Start MongoDB:**

   ```bash
   # Using Docker
   docker run -d -p 27017:27017 --name mongodb mongo:7.0

   # Or install MongoDB locally
   ```

2. **Install Dependencies:**

   ```bash
   # Install root dependencies
   npm install

   # Install all project dependencies
   npm run install:all
   ```

3. **Start Development Servers:**

   ```bash
   # Start both frontend and backend
   npm run dev

   # Or start individually
   npm run dev:frontend  # Frontend on http://localhost:3000
   npm run dev:backend   # Backend on http://localhost:5000
   ```

### Option 2: Docker Development

```bash
# Start development environment
docker-compose -f docker-compose.dev.yml up -d

# View logs
docker-compose -f docker-compose.dev.yml logs -f
```

## Docker Deployment

### Quick Start

1. **Make deployment script executable (Linux/Mac):**

   ```bash
   chmod +x deployment/deploy.sh
   ```

2. **Run deployment:**

   ```bash
   # Full deployment
   ./deployment/deploy.sh deploy

   # Or manually
   docker-compose up -d
   ```

### Manual Docker Commands

```bash
# Build images
docker-compose build

# Start services
docker-compose up -d

# Check status
docker-compose ps

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

### Service URLs

- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:5000
- **MongoDB:** localhost:27017
- **Redis:** localhost:6379 (if enabled)

## Production Deployment

### Environment Setup

1. **Update environment variables for production:**

   ```env
   NODE_ENV=production
   FRONTEND_URL=https://your-domain.com
   NEXT_PUBLIC_API_URL=https://api.your-domain.com
   MONGODB_URI=mongodb://your-production-db-url
   ```

2. **Security considerations:**
   - Use strong, unique passwords
   - Enable SSL/TLS certificates
   - Configure firewall rules
   - Set up monitoring and logging

### Cloud Deployment Options

#### Option 1: Docker on VPS

1. **Deploy to VPS:**

   ```bash
   # Copy files to server
   scp -r . user@your-server:/path/to/app

   # SSH into server
   ssh user@your-server

   # Run deployment
   cd /path/to/app
   ./deployment/deploy.sh deploy
   ```

2. **Set up reverse proxy (Nginx):**
   ```bash
   # Copy nginx configuration
   sudo cp nginx.conf /etc/nginx/sites-available/resumate
   sudo ln -s /etc/nginx/sites-available/resumate /etc/nginx/sites-enabled/
   sudo nginx -t
   sudo systemctl reload nginx
   ```

#### Option 2: Vercel + Railway/Heroku

1. **Frontend (Vercel):**

   ```bash
   # Install Vercel CLI
   npm i -g vercel

   # Deploy frontend
   cd frontend
   vercel --prod
   ```

2. **Backend (Railway/Heroku):**

   ```bash
   # Railway
   railway login
   railway init
   railway up

   # Or Heroku
   heroku create your-app-name
   git push heroku main
   ```

#### Option 3: AWS/GCP/Azure

- Use container services (ECS, Cloud Run, Container Instances)
- Set up managed databases (DocumentDB, Cloud Firestore, CosmosDB)
- Configure load balancers and CDN

### SSL/HTTPS Setup

1. **Using Let's Encrypt:**

   ```bash
   # Install certbot
   sudo apt install certbot python3-certbot-nginx

   # Get certificate
   sudo certbot --nginx -d your-domain.com

   # Auto-renewal
   sudo crontab -e
   # Add: 0 12 * * * /usr/bin/certbot renew --quiet
   ```

2. **Update nginx configuration for HTTPS**

## Monitoring and Maintenance

### Health Checks

```bash
# Check service health
curl http://localhost:5000/health
curl http://localhost:3000

# Check database
docker-compose exec mongodb mongosh --eval "db.adminCommand('ping')"
```

### Logging

```bash
# View application logs
docker-compose logs -f backend
docker-compose logs -f frontend

# View specific service logs
./deployment/deploy.sh logs backend
```

### Backup

```bash
# Create backup
./deployment/deploy.sh backup

# Manual MongoDB backup
docker-compose exec mongodb mongodump --out /tmp/backup
```

### Updates

```bash
# Pull latest changes
git pull origin main

# Rebuild and restart
docker-compose build
docker-compose up -d

# Or use deployment script
./deployment/deploy.sh restart
```

## Troubleshooting

### Common Issues

1. **Port conflicts:**

   ```bash
   # Check what's using ports
   netstat -tulpn | grep :3000
   netstat -tulpn | grep :5000

   # Kill processes if needed
   sudo kill -9 <PID>
   ```

2. **MongoDB connection issues:**

   ```bash
   # Check MongoDB status
   docker-compose exec mongodb mongosh --eval "db.adminCommand('ping')"

   # Restart MongoDB
   docker-compose restart mongodb
   ```

3. **Environment variable issues:**

   ```bash
   # Verify environment variables are loaded
   docker-compose exec backend printenv | grep CLERK
   ```

4. **Build failures:**

   ```bash
   # Clean Docker cache
   docker system prune -a

   # Rebuild without cache
   docker-compose build --no-cache
   ```

### Performance Optimization

1. **Enable caching:**

   - Uncomment Redis service in docker-compose.yml
   - Configure application to use Redis for caching

2. **Database optimization:**

   - Add database indexes
   - Monitor query performance
   - Set up database connection pooling

3. **Frontend optimization:**
   - Enable CDN for static assets
   - Implement service worker for caching
   - Optimize images and fonts

### Security Checklist

- [ ] Environment variables are secure
- [ ] Database has authentication enabled
- [ ] HTTPS is configured
- [ ] Rate limiting is enabled
- [ ] Security headers are set
- [ ] Regular backups are configured
- [ ] Monitoring and alerting is set up
- [ ] Dependencies are regularly updated

## Support

For issues and questions:

1. Check the [troubleshooting section](#troubleshooting)
2. Review application logs
3. Check GitHub issues
4. Contact support team

## Additional Resources

- [Docker Documentation](https://docs.docker.com/)
- [Next.js Deployment](https://nextjs.org/docs/deployment)
- [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
- [Clerk Documentation](https://clerk.dev/docs)
- [Nginx Configuration](https://nginx.org/en/docs/)
