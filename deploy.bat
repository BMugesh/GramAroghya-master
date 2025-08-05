@echo off
echo 🚀 GramAroghya Deployment Script
echo =================================

echo Choose deployment option:
echo 1) Railway (Backend) + Vercel (Frontend) - Recommended
echo 2) Docker (Local/Server)
echo 3) Railway only (Backend)
echo 4) Vercel only (Frontend)
echo 5) Exit

set /p choice="Enter your choice (1-5): "

if "%choice%"=="1" goto railway_vercel
if "%choice%"=="2" goto docker
if "%choice%"=="3" goto railway
if "%choice%"=="4" goto vercel
if "%choice%"=="5" goto exit
goto invalid

:railway_vercel
echo 🎯 Deploying to Railway + Vercel...
echo 🚂 First, let's deploy the backend to Railway...
echo Please run: npm install -g @railway/cli
echo Then run: railway login
echo Then run: railway init
echo Then run: railway up
echo Don't forget to set: railway variables set GEMINI_API_KEY=your_api_key_here
echo.
echo ▲ Next, let's deploy the frontend to Vercel...
echo Please run: npm install -g vercel
echo Then run: vercel login
echo Then run: vercel
echo Don't forget to set NEXT_PUBLIC_API_URL in Vercel dashboard
goto end

:docker
echo 🐳 Deploying with Docker...
docker-compose up --build -d
echo 🎉 Application deployed with Docker!
echo Frontend: http://localhost:3000
echo Backend: http://localhost:5000
goto end

:railway
echo 🚂 Deploying to Railway...
echo Please run: npm install -g @railway/cli
echo Then run: railway login
echo Then run: railway init
echo Then run: railway up
goto end

:vercel
echo ▲ Deploying to Vercel...
echo Please run: npm install -g vercel
echo Then run: vercel login
echo Then run: vercel
goto end

:invalid
echo ❌ Invalid choice. Please run the script again.
goto end

:exit
echo 👋 Goodbye!
goto end

:end
echo.
echo 📖 Check deployment-guide.md for detailed instructions
pause
