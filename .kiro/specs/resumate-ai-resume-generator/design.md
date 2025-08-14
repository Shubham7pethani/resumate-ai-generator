# Design Document

## Overview

Resumate is a full-stack web application that leverages AI to automatically generate professional resumes by analyzing user data from GitHub and LinkedIn. The system consists of a Next.js frontend for user interaction, a Node.js backend for API orchestration, and integrations with Clerk (authentication), GitHub API, LinkedIn API, and Hugging Face AI models.

## Architecture

### High-Level Architecture

```mermaid
graph TB
    A[User Browser] --> B[Next.js Frontend]
    B --> C[Node.js Backend API]
    C --> D[Clerk Authentication]
    C --> E[GitHub API]
    C --> F[LinkedIn API]
    C --> G[Hugging Face AI]
    C --> H[Database]
    C --> I[PDF Generation Service]
```

### Technology Stack

**Frontend:**

- Next.js 14 with App Router
- TypeScript for type safety
- Tailwind CSS for styling
- Clerk React SDK for authentication
- React components for UI

**Backend:**

- Node.js with Express.js
- TypeScript
- Clerk SDK for authentication verification
- Axios for API calls
- PDF generation library (jsPDF or Puppeteer)
- Database (PostgreSQL or MongoDB)

**External Services:**

- Clerk for authentication and user management
- GitHub API for repository and profile data
- LinkedIn API for professional profile data
- Hugging Face Inference API for AI resume generation

## Components and Interfaces

### Frontend Components

#### Authentication Components

- `SignInPage`: Clerk sign-in interface
- `SignUpPage`: Clerk sign-up interface
- `AuthGuard`: Protected route wrapper

#### Dashboard Components

- `Dashboard`: Main user interface after authentication
- `ConnectionStatus`: Shows GitHub/LinkedIn connection status
- `ConnectButton`: OAuth connection buttons for GitHub/LinkedIn
- `ResumePreview`: Displays generated resume
- `DownloadButton`: Handles resume download

#### Layout Components

- `Layout`: Main application layout
- `Header`: Navigation and user menu
- `Footer`: Application footer

### Backend API Endpoints

#### Authentication Routes

- `GET /api/auth/user` - Get current user info
- `POST /api/auth/verify` - Verify Clerk token

#### Connection Routes

- `POST /api/connect/github` - Initiate GitHub OAuth
- `GET /api/connect/github/callback` - Handle GitHub OAuth callback
- `POST /api/connect/linkedin` - Initiate LinkedIn OAuth
- `GET /api/connect/linkedin/callback` - Handle LinkedIn OAuth callback
- `GET /api/connections/status` - Get user's connection status

#### Data Processing Routes

- `POST /api/data/fetch` - Fetch data from connected accounts
- `GET /api/data/profile` - Get processed user profile data

#### Resume Generation Routes

- `POST /api/resume/generate` - Generate resume using AI
- `GET /api/resume/download/:id` - Download generated resume PDF

### Data Models

#### User Model

```typescript
interface User {
  id: string;
  clerkId: string;
  email: string;
  firstName?: string;
  lastName?: string;
  githubConnected: boolean;
  linkedinConnected: boolean;
  githubToken?: string;
  linkedinToken?: string;
  createdAt: Date;
  updatedAt: Date;
}
```

#### Profile Data Model

```typescript
interface ProfileData {
  userId: string;
  github: {
    username: string;
    repositories: Repository[];
    languages: string[];
    contributions: number;
    bio?: string;
  };
  linkedin: {
    headline?: string;
    summary?: string;
    experience: Experience[];
    education: Education[];
    skills: string[];
  };
  processedAt: Date;
}
```

#### Resume Model

```typescript
interface Resume {
  id: string;
  userId: string;
  content: {
    personalInfo: PersonalInfo;
    summary: string;
    skills: string[];
    experience: Experience[];
    projects: Project[];
    education: Education[];
  };
  pdfUrl?: string;
  createdAt: Date;
}
```

## Data Flow

### Authentication Flow

1. User visits application
2. Clerk handles sign-up/sign-in
3. Frontend receives Clerk session
4. Backend verifies Clerk token for API calls

### Account Connection Flow

1. User clicks connect GitHub/LinkedIn
2. Frontend initiates OAuth flow
3. User authorizes on external platform
4. Backend receives OAuth callback with access token
5. Backend stores encrypted tokens in database
6. Frontend updates connection status

### Data Extraction Flow

1. User triggers data fetch
2. Backend calls GitHub API with stored token
3. Backend calls LinkedIn API with stored token
4. Backend processes and structures raw data
5. Backend stores processed data in database

### Resume Generation Flow

1. User requests resume generation
2. Backend retrieves processed profile data
3. Backend formats data for AI model
4. Backend calls Hugging Face API with structured prompt
5. AI returns generated resume content
6. Backend formats content and generates PDF
7. Frontend displays preview and download option

## Error Handling

### API Error Handling

- Implement retry logic for external API calls
- Use circuit breaker pattern for unreliable services
- Provide fallback responses when services are unavailable
- Log all errors with appropriate context

### User Experience Error Handling

- Display user-friendly error messages
- Provide clear instructions for resolving issues
- Implement loading states for long-running operations
- Allow users to retry failed operations

### Security Error Handling

- Validate all inputs on both frontend and backend
- Sanitize data before processing
- Handle authentication failures gracefully
- Protect against common security vulnerabilities

## Testing Strategy

### Frontend Testing

- Unit tests for React components using Jest and React Testing Library
- Integration tests for user flows
- E2E tests using Playwright or Cypress
- Visual regression tests for UI components

### Backend Testing

- Unit tests for API endpoints and business logic
- Integration tests for database operations
- Mock external API calls in tests
- Test error handling scenarios

### Security Testing

- Test authentication and authorization flows
- Validate input sanitization
- Test OAuth implementations
- Security scanning for vulnerabilities

## Performance Considerations

### Frontend Optimization

- Implement code splitting and lazy loading
- Optimize images and assets
- Use React.memo for expensive components
- Implement proper caching strategies

### Backend Optimization

- Implement API response caching
- Use connection pooling for database
- Optimize database queries
- Implement rate limiting for external APIs

### Scalability

- Design stateless backend services
- Use environment variables for configuration
- Implement proper logging and monitoring
- Plan for horizontal scaling if needed
