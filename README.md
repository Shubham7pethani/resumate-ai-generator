# Resumate - AI-Powered Resume Generator

An intelligent resume generation platform that creates professional resumes by analyzing your GitHub repositories and LinkedIn profile using AI.

## 🚀 Features

- 🔐 **Secure Authentication** - Powered by Clerk with OAuth support
- 🔗 **Platform Integration** - Connect GitHub and LinkedIn accounts seamlessly
- 🤖 **AI-Powered Generation** - Uses Hugging Face AI to create personalized resumes
- 📄 **Professional Templates** - Multiple PDF templates (Professional, Modern, Creative, Technical)
- 📱 **Responsive Design** - Works perfectly on desktop, tablet, and mobile
- ⚡ **Real-time Processing** - Live data sync and processing status
- 🎨 **Customizable Output** - Choose focus areas and styling options
- 📊 **Data Analytics** - View your GitHub and LinkedIn data insights

## 🛠️ Tech Stack

### Frontend

- **Next.js 14** with App Router and TypeScript
- **Tailwind CSS** for responsive styling
- **Clerk** for authentication and user management
- **React Hooks** for state management
- **Jest & Testing Library** for testing

### Backend

- **Node.js** with Express and TypeScript
- **MongoDB** with Mongoose for data storage
- **Clerk SDK** for authentication verification
- **Puppeteer** for PDF generation
- **Comprehensive error handling** and logging

### Integrations

- **GitHub API** for repository and profile data
- **LinkedIn API** for professional profile information
- **Hugging Face AI** for intelligent resume generation
- **OAuth 2.0** for secure account connections

### DevOps & Deployment

- **Docker** containerization with multi-stage builds
- **Docker Compose** for local development
- **Nginx** reverse proxy configuration
- **Health checks** and monitoring
- **Automated deployment scripts**

## 🚀 Quick Start

### Prerequisites

- Node.js 18+
- Docker and Docker Compose
- Accounts: Clerk, GitHub OAuth, LinkedIn OAuth, Hugging Face

### 1. Clone and Setup

```bash
git clone <repository-url>
cd resumate
cp .env.example .env
# Configure your .env file with API keys
```

### 2. Development Mode

```bash
# Install all dependencies
npm run install:all

# Start development servers
npm run dev
```

### 3. Docker Deployment

```bash
# Quick deployment
./deployment/deploy.sh deploy

# Or manually
docker-compose up -d
```

**Access the application:**

- Frontend: http://localhost:3000
- Backend API: http://localhost:5000

## 📁 Project Structure

```
resumate/
├── frontend/                 # Next.js application
│   ├── src/
│   │   ├── app/             # App router pages
│   │   ├── components/      # React components
│   │   ├── hooks/           # Custom hooks
│   │   ├── context/         # React context
│   │   └── utils/           # Utility functions
│   ├── __tests__/           # Frontend tests
│   └── Dockerfile           # Frontend container
├── backend/                 # Node.js API
│   ├── src/
│   │   ├── routes/          # API routes
│   │   ├── services/        # Business logic
│   │   ├── models/          # Database models
│   │   ├── middleware/      # Express middleware
│   │   └── utils/           # Utility functions
│   ├── __tests__/           # Backend tests
│   └── Dockerfile           # Backend container
├── deployment/              # Deployment scripts
├── docker-compose.yml       # Docker services
├── nginx.conf              # Nginx configuration
└── DEPLOYMENT.md           # Deployment guide
```

## 🔧 Configuration

### Environment Variables

Copy `.env.example` to `.env` and configure:

```env
# Authentication
NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY=pk_test_...
CLERK_SECRET_KEY=sk_test_...

# OAuth Applications
GITHUB_CLIENT_ID=your_github_client_id
GITHUB_CLIENT_SECRET=your_github_client_secret
LINKEDIN_CLIENT_ID=your_linkedin_client_id
LINKEDIN_CLIENT_SECRET=your_linkedin_client_secret

# AI Service
HUGGING_FACE_API_KEY=your_hugging_face_token

# Security
JWT_SECRET=your_32_character_secret

# Database
MONGODB_URI=mongodb://localhost:27017/resumate
```

### API Keys Setup

1. **Clerk**: Create app at [clerk.dev](https://clerk.dev)
2. **GitHub**: Create OAuth app in GitHub Developer Settings
3. **LinkedIn**: Create app at [LinkedIn Developer Portal](https://developer.linkedin.com)
4. **Hugging Face**: Get API token from [huggingface.co](https://huggingface.co)

## 🧪 Testing

```bash
# Frontend tests
cd frontend && npm test

# Backend tests
cd backend && npm test

# Coverage reports
npm run test:coverage
```

## 📊 Features Overview

### User Journey

1. **Sign Up/Sign In** - Secure authentication with Clerk
2. **Connect Accounts** - OAuth integration with GitHub and LinkedIn
3. **Data Processing** - AI analyzes your profile and repositories
4. **Resume Generation** - Choose template and focus area
5. **Download PDF** - Professional resume ready for applications

### AI Capabilities

- **Smart Content Generation** - Analyzes your GitHub projects and LinkedIn experience
- **Skill Extraction** - Identifies technologies and skills from your repositories
- **Professional Summaries** - Creates compelling professional summaries
- **Project Descriptions** - Enhances project descriptions with technical details
- **Multiple Templates** - Professional, Modern, Creative, and Technical styles

### Data Security

- **OAuth 2.0** secure authentication
- **Encrypted token storage**
- **Rate limiting** and request validation
- **HTTPS enforcement** in production
- **Data privacy** compliance

## 🚀 Deployment

### Local Development

```bash
npm run dev
```

### Docker Production

```bash
./deployment/deploy.sh deploy
```

### Cloud Deployment

- **Frontend**: Deploy to Vercel, Netlify, or AWS
- **Backend**: Deploy to Railway, Heroku, or cloud containers
- **Database**: Use MongoDB Atlas or cloud database services

See [DEPLOYMENT.md](DEPLOYMENT.md) for detailed deployment instructions.

## 🔍 Monitoring

### Health Checks

```bash
curl http://localhost:5000/health
curl http://localhost:3000
```

### Logs

```bash
docker-compose logs -f backend
docker-compose logs -f frontend
```

### Performance

- **Response time monitoring**
- **Error rate tracking**
- **Resource usage metrics**
- **Database performance**

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines

- Follow TypeScript best practices
- Write tests for new features
- Update documentation
- Follow the existing code style
- Ensure all tests pass

## 📝 API Documentation

### Authentication

- `POST /api/auth/verify` - Verify Clerk token
- `GET /api/auth/user` - Get current user
- `GET /api/auth/connections` - Get connection status

### Data Processing

- `POST /api/data/fetch` - Fetch all account data
- `POST /api/data/github/process` - Process GitHub data
- `POST /api/data/linkedin/process` - Process LinkedIn data

### Resume Generation

- `POST /api/resume/generate` - Generate new resume
- `GET /api/resume/:id` - Get resume by ID
- `GET /api/resume/:id/download` - Download PDF
- `DELETE /api/resume/:id` - Delete resume

## 🐛 Troubleshooting

### Common Issues

1. **Port conflicts** - Check if ports 3000/5000 are available
2. **MongoDB connection** - Ensure MongoDB is running
3. **Environment variables** - Verify all required vars are set
4. **OAuth redirects** - Check callback URLs match your setup

### Debug Mode

```bash
# Enable debug logging
NODE_ENV=development npm run dev

# View detailed logs
docker-compose logs -f
```

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [Clerk](https://clerk.dev) for authentication
- [Hugging Face](https://huggingface.co) for AI capabilities
- [GitHub API](https://docs.github.com/en/rest) for repository data
- [LinkedIn API](https://docs.microsoft.com/en-us/linkedin/) for profile data
- [Next.js](https://nextjs.org) for the frontend framework
- [Express.js](https://expressjs.com) for the backend framework

## 📞 Support

- 📧 Email: support@resumate.com
- 🐛 Issues: [GitHub Issues](https://github.com/your-repo/issues)
- 📖 Documentation: [Wiki](https://github.com/your-repo/wiki)
- 💬 Discussions: [GitHub Discussions](https://github.com/your-repo/discussions)

---

**Made with ❤️ by the Resumate Team**
