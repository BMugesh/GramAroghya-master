# 🏥 GramAroghya - Restructured for Easy Deployment

## 📁 New Project Structure

```
📦 GramAroghya/
├── 📁 backend/                     # 🐍 Python Flask API
│   ├── backend.py                  # Main Flask server
│   ├── requirements.txt            # Python dependencies
│   ├── mock_backend.py             # Mock server for testing
│   ├── test_*.py                   # Test files
│   ├── Procfile                    # Deployment config
│   ├── railway.toml                # Railway config
│   ├── render.yaml                 # Render config
│   ├── .gitignore                  # Backend gitignore
│   └── README.md                   # Backend deployment guide
│
├── 📁 frontend/                    # ⚛️ Next.js React App
│   ├── 📁 app/                     # Next.js pages
│   ├── 📁 components/              # React components
│   ├── 📁 lib/                     # Utilities
│   ├── 📁 hooks/                   # Custom hooks
│   ├── 📁 styles/                  # CSS files
│   ├── 📁 public/                  # Static assets
│   ├── package.json                # Node.js dependencies
│   ├── next.config.mjs             # Next.js config
│   ├── tailwind.config.js          # Tailwind config
│   ├── tsconfig.json               # TypeScript config
│   ├── .gitignore                  # Frontend gitignore
│   └── README.md                   # Frontend deployment guide
│
└── 📁 deployment-docs/             # 📖 Deployment guides
    ├── deployment-guide.md         # Detailed guide
    ├── DEPLOYMENT_README.md        # Quick start
    └── PROJECT_STRUCTURE.md        # This file
```

## 🚀 Deployment Benefits

### ✅ **Easier Deployment:**
- **Separate repositories** for backend and frontend
- **Independent scaling** and deployment
- **Platform-specific optimizations**
- **Cleaner CI/CD pipelines**

### ✅ **Better Organization:**
- **Clear separation** of concerns
- **Independent development** workflows
- **Easier maintenance** and updates
- **Team collaboration** friendly

## 🎯 Deployment Options

### Option 1: Separate Repositories (Recommended)

**Create two separate Git repositories:**

1. **Backend Repository:**
   ```bash
   cd backend/
   git init
   git add .
   git commit -m "Initial backend commit"
   git remote add origin https://github.com/yourusername/gramaroghya-backend.git
   git push -u origin main
   ```

2. **Frontend Repository:**
   ```bash
   cd frontend/
   git init
   git add .
   git commit -m "Initial frontend commit"
   git remote add origin https://github.com/yourusername/gramaroghya-frontend.git
   git push -u origin main
   ```

### Option 2: Monorepo with Subdirectories

**Keep everything in one repository but deploy subdirectories:**

```bash
# Deploy backend from /backend folder
# Deploy frontend from /frontend folder
```

## 🔧 Quick Deploy Commands

### Backend (Railway)
```bash
cd backend/
railway login
railway init
railway up
railway variables set GEMINI_API_KEY=your_api_key
```

### Frontend (Vercel)
```bash
cd frontend/
vercel
# Set NEXT_PUBLIC_API_URL in Vercel dashboard
```

## 🌐 Platform-Specific Deployment

### Backend Platforms:
- **Railway** - `cd backend && railway up`
- **Render** - Connect `/backend` folder
- **Heroku** - `cd backend && git push heroku main`
- **Google Cloud Run** - Deploy from `/backend`

### Frontend Platforms:
- **Vercel** - `cd frontend && vercel`
- **Netlify** - Connect `/frontend` folder
- **Railway** - `cd frontend && railway up`
- **AWS Amplify** - Deploy from `/frontend`

## 🔑 Environment Variables

### Backend:
```
GEMINI_API_KEY=your_google_gemini_api_key
FLASK_ENV=production
```

### Frontend:
```
NEXT_PUBLIC_API_URL=https://your-backend-url.railway.app
```

## 📋 Migration Checklist

- [x] ✅ Backend files moved to `/backend/`
- [x] ✅ Frontend files moved to `/frontend/`
- [x] ✅ Deployment configs created for each
- [x] ✅ README files created for each
- [x] ✅ .gitignore files created for each
- [ ] 🔄 Test backend deployment
- [ ] 🔄 Test frontend deployment
- [ ] 🔄 Update CORS settings
- [ ] 🔄 Test full application

## 🎉 Next Steps

1. **Test the restructured project locally**
2. **Deploy backend to Railway/Render**
3. **Deploy frontend to Vercel/Netlify**
4. **Update environment variables**
5. **Test the deployed application**

This new structure makes your project much easier to deploy and maintain! 🚀
