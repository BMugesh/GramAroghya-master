#!/bin/bash

echo "🚂 GramAroghya Backend Deployment"
echo "================================="

echo "Choose deployment platform:"
echo "1) Railway (Recommended)"
echo "2) Render"
echo "3) Heroku"
echo "4) Exit"

read -p "Enter your choice (1-4): " choice

case $choice in
    1)
        echo "🚂 Deploying to Railway..."
        if ! command -v railway &> /dev/null; then
            echo "Installing Railway CLI..."
            npm install -g @railway/cli
        fi
        railway login
        railway init
        railway up
        echo "🎉 Backend deployed to Railway!"
        echo "Don't forget to set: railway variables set GEMINI_API_KEY=your_api_key_here"
        ;;
    2)
        echo "🎨 Deploying to Render..."
        echo "1. Go to render.com"
        echo "2. Connect this repository"
        echo "3. Select 'Web Service'"
        echo "4. Set root directory to 'backend'"
        echo "5. Set environment variable: GEMINI_API_KEY"
        ;;
    3)
        echo "🟣 Deploying to Heroku..."
        if ! command -v heroku &> /dev/null; then
            echo "Please install Heroku CLI first"
            exit 1
        fi
        heroku create gramaroghya-backend
        git push heroku main
        heroku config:set GEMINI_API_KEY=your_api_key_here
        ;;
    4)
        echo "👋 Goodbye!"
        exit 0
        ;;
    *)
        echo "❌ Invalid choice"
        exit 1
        ;;
esac
