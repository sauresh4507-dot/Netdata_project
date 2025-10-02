
@echo off
echo ======================================
echo Netdata Installation Script (Windows)
echo ======================================
echo.

echo Checking Docker installation...
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Docker is not installed. Please install Docker Desktop first.
    echo Visit: https://www.docker.com/products/docker-desktop
    pause
    exit /b 1
)

echo Docker is installed
echo.

echo Pulling Netdata Docker image...
docker pull netdata/netdata
echo.

echo Stopping existing Netdata container (if any)...
docker stop netdata >nul 2>&1
docker rm netdata >nul 2>&1
echo.

echo Starting Netdata container...
docker run -d --name=netdata -p 19999:19999 --restart unless-stopped netdata/netdata
echo.

echo Waiting for Netdata to start...
timeout /t 5 >nul
echo.

docker ps | findstr netdata >nul 2>&1
if %errorlevel% equ 0 (
    echo Netdata is running successfully!
    echo.
    echo ======================================
    echo Access Netdata Dashboard at:
    echo http://localhost:19999
    echo ======================================
    echo.
    echo To view logs: docker logs netdata
    echo To stop: docker stop netdata
    echo.
) else (
    echo Failed to start Netdata
    echo Check logs with: docker logs netdata
)

pause