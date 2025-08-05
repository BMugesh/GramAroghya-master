# 🏥 GramAroghya Backend

Flask API server with AI-powered health assistance.

## 🚀 Quick Deploy

### Railway (Recommended)
```bash
# Install Railway CLI
npm install -g @railway/cli

# Login and deploy
railway login
railway init
railway up

# Set environment variables
railway variables set GEMINI_API_KEY=your_api_key_here
```

### Render
1. Connect this repository to Render
2. Select "Web Service"
3. Set environment variable: `GEMINI_API_KEY`
4. Deploy automatically

### Heroku
```bash
# Install Heroku CLI
heroku create your-app-name
git push heroku main
heroku config:set GEMINI_API_KEY=your_api_key_here
```

## 🔧 Local Development

```bash
# Install dependencies
pip install -r requirements.txt

# Set environment variable
export GEMINI_API_KEY=your_api_key_here

# Run server
python backend.py
```

## 📋 Environment Variables

- `GEMINI_API_KEY` - Your Google Gemini API key
- `FLASK_ENV` - Set to 'production' for deployment
- `PORT` - Port number (set automatically by hosting platforms)

## 🔗 API Endpoints

- `POST /ask` - AI health assistant
- `POST /doctors` - Find doctors
- `GET /news` - Health news
- `POST /location` - Location services

## 🌐 CORS Configuration

Update the CORS origins in `backend.py` to include your frontend domain:

```python
CORS(app, origins=['https://your-frontend-domain.vercel.app'])
```
