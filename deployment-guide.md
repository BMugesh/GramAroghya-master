# 🚀 GramAroghya Deployment Guide

## Overview
This is a full-stack application with:
- **Frontend**: Next.js React app
- **Backend**: Python Flask API server

## 🎯 Deployment Options

### Option 1: Separate Deployment (Recommended)

#### Frontend Deployment (Vercel)
1. **Prepare for Vercel:**
   ```bash
   # Install Vercel CLI
   npm i -g vercel
   
   # Login to Vercel
   vercel login
   ```

2. **Deploy Frontend:**
   ```bash
   # From project root
   vercel
   
   # Follow prompts:
   # - Set up and deploy? Y
   # - Which scope? (your account)
   # - Link to existing project? N
   # - Project name: gramaroghya
   # - Directory: ./ (current directory)
   # - Override settings? N
   ```

3. **Environment Variables on Vercel:**
   - Go to Vercel Dashboard → Project → Settings → Environment Variables
   - Add any required environment variables

#### Backend Deployment (Railway/Render/Heroku)

**Option A: Railway (Recommended)**
1. **Prepare backend:**
   ```bash
   # Create Procfile
   echo "web: python backend.py" > Procfile
   
   # Update backend.py to use PORT from environment
   # Add at the end of backend.py:
   if __name__ == '__main__':
       port = int(os.environ.get('PORT', 5000))
       app.run(host='0.0.0.0', port=port)
   ```

2. **Deploy to Railway:**
   - Go to railway.app
   - Connect GitHub repository
   - Select your repository
   - Railway auto-detects Python and deploys

**Option B: Render**
1. **Create render.yaml:**
   ```yaml
   services:
     - type: web
       name: gramaroghya-backend
       env: python
       buildCommand: pip install -r requirements.txt
       startCommand: python backend.py
       envVars:
         - key: GEMINI_API_KEY
           sync: false
   ```

2. **Deploy:**
   - Go to render.com
   - Connect repository
   - Select "Web Service"
   - Configure environment variables

### Option 2: Single Platform Deployment

#### Deploy Everything to Railway
1. **Create railway.toml:**
   ```toml
   [build]
   builder = "nixpacks"
   
   [deploy]
   startCommand = "python backend.py"
   
   [[services]]
   name = "backend"
   source = "."
   
   [[services]]
   name = "frontend"
   source = "."
   buildCommand = "npm run build"
   startCommand = "npm start"
   ```

#### Deploy to Docker (Advanced)
1. **Create Dockerfile for backend:**
   ```dockerfile
   FROM python:3.9-slim
   WORKDIR /app
   COPY requirements.txt .
   RUN pip install -r requirements.txt
   COPY . .
   EXPOSE 5000
   CMD ["python", "backend.py"]
   ```

2. **Create Dockerfile for frontend:**
   ```dockerfile
   FROM node:18-alpine
   WORKDIR /app
   COPY package*.json ./
   RUN npm ci --only=production
   COPY . .
   RUN npm run build
   EXPOSE 3000
   CMD ["npm", "start"]
   ```

3. **Create docker-compose.yml:**
   ```yaml
   version: '3.8'
   services:
     backend:
       build: 
         context: .
         dockerfile: Dockerfile.backend
       ports:
         - "5000:5000"
       environment:
         - GEMINI_API_KEY=${GEMINI_API_KEY}
     
     frontend:
       build:
         context: .
         dockerfile: Dockerfile.frontend
       ports:
         - "3000:3000"
       depends_on:
         - backend
   ```

## 🔧 Pre-Deployment Setup

### 1. Update Backend for Production
```python
# Add to backend.py
import os

# Production configuration
if __name__ == '__main__':
    port = int(os.environ.get('PORT', 5000))
    debug = os.environ.get('FLASK_ENV') == 'development'
    app.run(host='0.0.0.0', port=port, debug=debug)
```

### 2. Update Frontend API URLs
```typescript
// Create lib/config.ts
export const API_BASE_URL = process.env.NODE_ENV === 'production' 
  ? 'https://your-backend-url.railway.app'
  : 'http://localhost:5000'
```

### 3. Environment Variables Needed
**Backend:**
- `GEMINI_API_KEY` - Your Google Gemini API key
- `FLASK_ENV` - Set to 'production'
- `PORT` - Will be set automatically by hosting platform

**Frontend:**
- `NEXT_PUBLIC_API_URL` - Your backend URL
- Any other public environment variables

## 📋 Step-by-Step Quick Deploy

### Quick Deploy to Vercel + Railway

1. **Deploy Backend to Railway:**
   ```bash
   # Install Railway CLI
   npm install -g @railway/cli
   
   # Login
   railway login
   
   # Initialize project
   railway init
   
   # Deploy
   railway up
   
   # Set environment variables
   railway variables set GEMINI_API_KEY=your_api_key_here
   ```

2. **Deploy Frontend to Vercel:**
   ```bash
   # Install Vercel CLI
   npm i -g vercel
   
   # Deploy
   vercel
   
   # Set environment variables in Vercel dashboard
   # NEXT_PUBLIC_API_URL=https://your-railway-backend-url
   ```

3. **Update CORS in backend.py:**
   ```python
   # Update CORS to allow your Vercel domain
   CORS(app, origins=['https://your-vercel-app.vercel.app'])
   ```

## 🔒 Security Checklist

- [ ] Set all environment variables securely
- [ ] Update CORS origins for production
- [ ] Remove debug mode in production
- [ ] Secure API endpoints
- [ ] Add rate limiting if needed
- [ ] Use HTTPS for all communications

## 🌐 Domain Setup (Optional)

1. **Custom Domain for Frontend:**
   - Vercel: Project Settings → Domains
   - Add your custom domain

2. **Custom Domain for Backend:**
   - Railway: Project Settings → Domains
   - Add custom domain or use Railway subdomain

## 📊 Monitoring & Logs

- **Vercel**: Built-in analytics and logs
- **Railway**: Built-in monitoring and logs
- **Error Tracking**: Consider adding Sentry for error monitoring

## 🚀 Recommended Quick Start

For fastest deployment:

1. **Backend → Railway** (easiest Python hosting)
2. **Frontend → Vercel** (best Next.js hosting)
3. **Domain → Cloudflare** (optional, for custom domains)

This gives you:
- ✅ Free hosting for both services
- ✅ Automatic deployments from Git
- ✅ Built-in SSL certificates
- ✅ Global CDN
- ✅ Easy scaling
