# 🚀 Quick Deployment Guide

## 🎯 Fastest Way to Deploy (5 minutes)

### Step 1: Deploy Backend to Railway
```bash
# Install Railway CLI
npm install -g @railway/cli

# Login and deploy
railway login
railway init
railway up

# Set environment variable
railway variables set GEMINI_API_KEY=your_gemini_api_key_here
```

### Step 2: Deploy Frontend to Vercel
```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
vercel

# Set environment variable in Vercel dashboard:
# NEXT_PUBLIC_API_URL=https://your-railway-url.railway.app
```

## 🔧 What You Need

### Required:
- **Google Gemini API Key** - Get from [Google AI Studio](https://makersuite.google.com/app/apikey)
- **GitHub Account** - For connecting to deployment platforms
- **Railway Account** - Sign up at [railway.app](https://railway.app)
- **Vercel Account** - Sign up at [vercel.com](https://vercel.com)

### Optional:
- Custom domain
- Docker (for local deployment)

## 🎮 Easy Deploy Options

### Option 1: One-Click Deploy (Recommended)

**Backend (Railway):**
1. Go to [railway.app](https://railway.app)
2. Click "Deploy from GitHub repo"
3. Connect your repository
4. Set environment variable: `GEMINI_API_KEY`
5. Deploy automatically detects Python and runs `backend.py`

**Frontend (Vercel):**
1. Go to [vercel.com](https://vercel.com)
2. Click "New Project"
3. Import your GitHub repository
4. Set environment variable: `NEXT_PUBLIC_API_URL`
5. Deploy automatically detects Next.js and builds

### Option 2: Command Line Deploy

**Windows Users:**
```cmd
# Run the deployment script
deploy.bat
```

**Mac/Linux Users:**
```bash
# Run the deployment script
./deploy.sh
```

### Option 3: Docker Deploy (Local/Server)
```bash
# Build and run everything
docker-compose up --build -d

# Access your app
# Frontend: http://localhost:3000
# Backend: http://localhost:5000
```

## 🔑 Environment Variables

### Backend (.env file or hosting platform):
```
GEMINI_API_KEY=your_google_gemini_api_key
FLASK_ENV=production
```

### Frontend (Vercel dashboard or .env.local):
```
NEXT_PUBLIC_API_URL=https://your-backend-url.railway.app
```

## 🌐 After Deployment

1. **Test your backend**: Visit `https://your-backend-url.railway.app`
2. **Test your frontend**: Visit `https://your-frontend-url.vercel.app`
3. **Update CORS**: Make sure backend allows your frontend domain
4. **Custom Domain**: Add custom domains in Railway/Vercel dashboards

## 🆘 Troubleshooting

### Common Issues:

**CORS Error:**
- Update `backend.py` CORS settings to include your frontend URL

**API Key Error:**
- Make sure `GEMINI_API_KEY` is set correctly in Railway

**Build Failed:**
- Check that all dependencies are in `requirements.txt` and `package.json`

**404 Errors:**
- Verify `NEXT_PUBLIC_API_URL` points to your Railway backend URL

## 📞 Support

- Check `deployment-guide.md` for detailed instructions
- Railway docs: [docs.railway.app](https://docs.railway.app)
- Vercel docs: [vercel.com/docs](https://vercel.com/docs)

## 🎉 Success!

Once deployed, your app will be live at:
- **Frontend**: `https://your-app.vercel.app`
- **Backend**: `https://your-app.railway.app`

Share your deployed app with the world! 🌍
