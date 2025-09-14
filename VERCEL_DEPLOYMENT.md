# Vercel Deployment Guide for W Tracking Application

This guide explains how to deploy the W Tracking application to Vercel. Since this is a Spring Boot application with a static frontend, we'll need to deploy the frontend and backend separately.

## Frontend Deployment to Vercel

### Prerequisites

1. A Vercel account (sign up at https://vercel.com)
2. Git repository with your code (GitHub, GitLab, or Bitbucket)

### Configuration Files

The following files have been added to your project to facilitate Vercel deployment:

1. **vercel.json** - Configures how Vercel should build and serve your static files
2. **package.json** - Provides metadata about your project for Vercel

### Deployment Steps

1. **Push your code to a Git repository**
   - Create a repository on GitHub, GitLab, or Bitbucket
   - Push your code to the repository

2. **Import your project to Vercel**
   - Go to https://vercel.com/new
   - Select your Git provider and repository
   - Configure the project settings:
     - Framework Preset: Other
     - Build Command: Leave empty (or use `npm run build` if you add build steps later)
     - Output Directory: `static`
     - Install Command: Leave empty

3. **Configure environment variables**
   - In your Vercel project settings, add an environment variable:
     - Name: `BACKEND_API_URL`
     - Value: The URL of your deployed backend API (see Backend Deployment section)

4. **Deploy**
   - Click "Deploy" and wait for the deployment to complete
   - Vercel will provide you with a deployment URL (e.g., https://your-project.vercel.app)

## Backend Deployment

Since Vercel primarily supports JavaScript/TypeScript applications, you'll need to deploy your Spring Boot backend separately. Here are some options:

### Option 1: Deploy to a PaaS like Heroku

1. Create a Heroku account and install the Heroku CLI
2. Create a new Heroku app: `heroku create w-tracking-backend`
3. Add the Java buildpack: `heroku buildpacks:set heroku/java`
4. Configure the database (Heroku PostgreSQL or another provider)
5. Update your `application.properties` for production
6. Deploy: `git push heroku main`

### Option 2: Deploy to Railway

1. Create a Railway account (https://railway.app)
2. Create a new project and select "Deploy from GitHub"
3. Connect your repository
4. Add a PostgreSQL database service
5. Configure environment variables
6. Deploy

### Option 3: Deploy to a VPS or cloud provider

1. Set up a VPS on providers like DigitalOcean, AWS, or Google Cloud
2. Install Java and necessary dependencies
3. Build your application: `mvn clean package`
4. Run your application: `java -jar target/w-tracking-0.0.1-SNAPSHOT.jar`

## Connecting Frontend to Backend

The frontend code has been updated to use a dynamic API base URL:

```javascript
function getApiBaseUrl() {
  return window.location.hostname.includes('vercel.app') 
    ? 'https://your-backend-api-url.com' // Replace with your actual backend API URL
    : '';
}
```

**Important:** You need to update the URL in the `getApiBaseUrl()` function in `script.js` with your actual backend URL before deploying.

## CORS Configuration

Your Spring Boot application already has CORS configured, but you may need to update it to allow requests from your Vercel domain:

```java
@Override
public void addCorsMappings(CorsRegistry registry) {
    registry.addMapping("/api/**")
            .allowedOrigins("https://your-project.vercel.app") // Update with your Vercel URL
            .allowedMethods("GET", "POST", "PUT", "DELETE", "OPTIONS")
            .allowedHeaders("*")
            .allowCredentials(false);
}
```

## Troubleshooting

1. **API Calls Failing**: Ensure your backend URL is correct in the `getApiBaseUrl()` function
2. **CORS Errors**: Update your backend CORS configuration to allow requests from your Vercel domain
3. **Database Connection Issues**: Check your database configuration in `application.properties`
4. **404 Errors**: Verify your Vercel routes in `vercel.json`

## Next Steps

1. Set up a custom domain for your Vercel deployment
2. Configure CI/CD for automatic deployments
3. Add monitoring and logging
4. Set up SSL for your backend API