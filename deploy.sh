#!/bin/bash

# GramAroghya Deployment Script
echo "🚀 GramAroghya Deployment Script"
echo "================================="

# Check if required tools are installed
check_tool() {
    if ! command -v $1 &> /dev/null; then
        echo "❌ $1 is not installed. Please install it first."
        exit 1
    else
        echo "✅ $1 is installed"
    fi
}

# Function to deploy to Railway
deploy_railway() {
    echo "🚂 Deploying to Railway..."
    
    # Check if Railway CLI is installed
    check_tool "railway"
    
    # Login to Railway
    echo "Please login to Railway:"
    railway login
    
    # Initialize project
    railway init
    
    # Deploy
    railway up
    
    echo "🎉 Backend deployed to Railway!"
    echo "Don't forget to set your environment variables:"
    echo "railway variables set GEMINI_API_KEY=your_api_key_here"
}

# Function to deploy to Vercel
deploy_vercel() {
    echo "▲ Deploying to Vercel..."
    
    # Check if Vercel CLI is installed
    check_tool "vercel"
    
    # Login to Vercel
    echo "Please login to Vercel:"
    vercel login
    
    # Deploy
    vercel
    
    echo "🎉 Frontend deployed to Vercel!"
    echo "Don't forget to set your environment variables in Vercel dashboard:"
    echo "NEXT_PUBLIC_API_URL=https://your-railway-backend-url"
}

# Function to deploy with Docker
deploy_docker() {
    echo "🐳 Deploying with Docker..."
    
    # Check if Docker is installed
    check_tool "docker"
    check_tool "docker-compose"
    
    # Build and run
    docker-compose up --build -d
    
    echo "🎉 Application deployed with Docker!"
    echo "Frontend: http://localhost:3000"
    echo "Backend: http://localhost:5000"
}

# Main menu
echo "Choose deployment option:"
echo "1) Railway (Backend) + Vercel (Frontend) - Recommended"
echo "2) Docker (Local/Server)"
echo "3) Railway only (Backend)"
echo "4) Vercel only (Frontend)"
echo "5) Exit"

read -p "Enter your choice (1-5): " choice

case $choice in
    1)
        echo "🎯 Deploying to Railway + Vercel..."
        deploy_railway
        echo ""
        deploy_vercel
        ;;
    2)
        deploy_docker
        ;;
    3)
        deploy_railway
        ;;
    4)
        deploy_vercel
        ;;
    5)
        echo "👋 Goodbye!"
        exit 0
        ;;
    *)
        echo "❌ Invalid choice. Please run the script again."
        exit 1
        ;;
esac

echo ""
echo "🎉 Deployment completed!"
echo "📖 Check deployment-guide.md for detailed instructions"
