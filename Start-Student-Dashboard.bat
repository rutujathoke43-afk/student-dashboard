
@echo off
title Student Dashboard Launcher

echo Starting Docker Desktop...
start "" "C:\Users\thoke\AppData\Local\Programs\DockerDesktop\Docker Desktop.exe"

echo Waiting for Docker to start...
:WAIT
docker info >nul 2>&1
if errorlevel 1 (
    timeout /t 3 /nobreak >nul
    goto WAIT
)

echo Starting Student Dashboard...
docker start student-dashboard-container

timeout /t 5 /nobreak >nul
start "" "http://localhost:8080"

echo Student Dashboard is ready!
pause
