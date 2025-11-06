# Tic Tac Toe Pro - Startup Script
# This script starts the application using Docker Compose

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Tic Tac Toe Pro - Starting Services  " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Docker is running
Write-Host "Checking Docker..." -ForegroundColor Yellow
try {
    docker info | Out-Null
    Write-Host "✓ Docker is running" -ForegroundColor Green
} catch {
    Write-Host "✗ Docker is not running!" -ForegroundColor Red
    Write-Host "Please start Docker Desktop and try again." -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Building and starting services..." -ForegroundColor Yellow
Write-Host "This may take a few minutes on first run..." -ForegroundColor Yellow
Write-Host ""

# Start services
docker compose up --build

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Services started successfully!       " -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Frontend: http://localhost:3000" -ForegroundColor Green
Write-Host "Backend API: http://localhost:4000" -ForegroundColor Green
Write-Host "Swagger Docs: http://localhost:4000/api-docs" -ForegroundColor Green
Write-Host ""
Write-Host "Press Ctrl+C to stop the services" -ForegroundColor Yellow

