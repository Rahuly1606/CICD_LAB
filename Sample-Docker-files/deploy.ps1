# Deployment Script for Docker Desktop Kubernetes
# Run this script in PowerShell

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Kubernetes Deployment Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Check if Docker is running
Write-Host "Step 1: Checking Docker Desktop..." -ForegroundColor Yellow
docker version | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Docker is not running. Please start Docker Desktop." -ForegroundColor Red
    exit 1
}
Write-Host "✓ Docker is running" -ForegroundColor Green
Write-Host ""

# Step 2: Check if Kubernetes is enabled
Write-Host "Step 2: Checking Kubernetes..." -ForegroundColor Yellow
kubectl version --client | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: kubectl not found. Please enable Kubernetes in Docker Desktop." -ForegroundColor Red
    exit 1
}
Write-Host "✓ kubectl is available" -ForegroundColor Green
Write-Host ""

# Step 3: Build Docker Images
Write-Host "Step 3: Building Docker Images..." -ForegroundColor Yellow
Write-Host "Building backend image..." -ForegroundColor Cyan
docker build -t ecommerce-backend:v1 -f Dockerfile.backend .
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to build backend image" -ForegroundColor Red
    exit 1
}

Write-Host "Building frontend image..." -ForegroundColor Cyan
docker build -t ecommerce-frontend:v1 -f Dockerfile.frontend .
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to build frontend image" -ForegroundColor Red
    exit 1
}
Write-Host "✓ Images built successfully" -ForegroundColor Green
Write-Host ""

# Step 4: Apply Kubernetes deployment
Write-Host "Step 4: Deploying to Kubernetes..." -ForegroundColor Yellow
kubectl apply -f fullstack-deployment.yaml
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to apply deployment" -ForegroundColor Red
    exit 1
}
Write-Host "✓ Deployment applied successfully" -ForegroundColor Green
Write-Host ""

# Step 5: Wait for pods to be ready
Write-Host "Step 5: Waiting for pods to be ready..." -ForegroundColor Yellow
Write-Host "This may take a few minutes..." -ForegroundColor Cyan
Start-Sleep -Seconds 10

# Show status
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Deployment Status" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
kubectl get pods
Write-Host ""
kubectl get services
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Access Your Applications:" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Frontend: http://localhost:30082" -ForegroundColor Green
Write-Host "Backend:  http://localhost:30083" -ForegroundColor Green
Write-Host ""
Write-Host "To check logs, use:" -ForegroundColor Yellow
Write-Host "  kubectl logs <pod-name>" -ForegroundColor White
Write-Host ""
Write-Host "To check pod status:" -ForegroundColor Yellow
Write-Host "  kubectl get pods" -ForegroundColor White
Write-Host ""