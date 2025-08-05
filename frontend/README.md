# 🏥 GramAroghya Frontend

Modern Next.js healthcare analytics dashboard with interactive charts and AI-powered features.

## 🚀 Quick Deploy

### Vercel (Recommended)
```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
vercel

# Set environment variables in Vercel dashboard:
# NEXT_PUBLIC_API_URL=https://your-backend-url.railway.app
```

### Netlify
1. Connect this repository to Netlify
2. Set build command: `npm run build`
3. Set publish directory: `.next`
4. Set environment variable: `NEXT_PUBLIC_API_URL`

### Railway
```bash
# Install Railway CLI
npm install -g @railway/cli

# Deploy
railway login
railway init
railway up
```

## 🔧 Local Development

```bash
# Install dependencies
npm install

# Set environment variable
# Create .env.local file:
echo "NEXT_PUBLIC_API_URL=http://localhost:5000" > .env.local

# Run development server
npm run dev
```

## 📋 Environment Variables

- `NEXT_PUBLIC_API_URL` - Your backend API URL
- `NODE_ENV` - Set automatically by hosting platforms

## 🎯 Features

- **Health Insights Dashboard** - Interactive analytics with time series data (2005-2025)
- **AI Health Assistant** - Powered by Google Gemini
- **Doctor Finder** - Location-based doctor search
- **Interactive Maps** - Healthcare facility mapping
- **Health News** - Real-time health news aggregation
- **Responsive Design** - Works on all devices

## 🔗 API Integration

The frontend connects to the backend API. Make sure to:

1. Deploy the backend first
2. Set `NEXT_PUBLIC_API_URL` to your backend URL
3. Update CORS settings in backend to allow your frontend domain

## 📊 Charts & Analytics

- Urban-Rural Health Disparity Analysis
- Disease Burden Trends
- State-wise Healthcare Analysis
- Interactive time series visualizations
- Real-time data updates
