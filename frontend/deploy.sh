#!/bin/bash

echo "▲ GramAroghya Frontend Deployment"
echo "=================================="

echo "Choose deployment platform:"
echo "1) Vercel (Recommended)"
echo "2) Netlify"
echo "3) Railway"
echo "4) Exit"

read -p "Enter your choice (1-4): " choice

case $choice in
    1)
        echo "▲ Deploying to Vercel..."
        if ! command -v vercel &> /dev/null; then
            echo "Installing Vercel CLI..."
            npm install -g vercel
        fi
        vercel login
        vercel
        echo "🎉 Frontend deployed to Vercel!"
        echo "Don't forget to set NEXT_PUBLIC_API_URL in Vercel dashboard"
        ;;
    2)
        echo "🟢 Deploying to Netlify..."
        echo "1. Go to netlify.com"
        echo "2. Connect this repository"
        echo "3. Set build command: npm run build"
        echo "4. Set publish directory: .next"
        echo "5. Set environment variable: NEXT_PUBLIC_API_URL"
        ;;
    3)
        echo "🚂 Deploying to Railway..."
        if ! command -v railway &> /dev/null; then
            echo "Installing Railway CLI..."
            npm install -g @railway/cli
        fi
        railway login
        railway init
        railway up
        echo "🎉 Frontend deployed to Railway!"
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
