# Deployment Guide

This guide covers multiple deployment options for the Tic Tac Toe Pro Game application.

## Table of Contents

- [Prerequisites](#prerequisites)
- [Environment Variables](#environment-variables)
- [Docker Compose Deployment](#docker-compose-deployment)
- [Kubernetes Deployment](#kubernetes-deployment)
- [Cloud Platform Deployment](#cloud-platform-deployment)
- [Troubleshooting](#troubleshooting)

## Prerequisites

- Docker and Docker Compose installed
- Node.js 16+ and npm (for local development)
- MongoDB instance (local or cloud-based like MongoDB Atlas)
- Kubernetes cluster (for Kubernetes deployment)
- kubectl configured (for Kubernetes deployment)

## Environment Variables

### Backend Environment Variables

Create a `.env` file in the `backend/` directory:

```env
MONGO_URI=your-mongodb-connection-string
JWT_SECRET=your-strong-jwt-secret-key
PORT=4000
NODE_ENV=production
```

**Important Notes:**
- `MONGO_URI`: Your MongoDB connection string
  - Local: `mongodb://localhost:27017/tic-tac-toe`
  - MongoDB Atlas: `mongodb+srv://username:password@cluster.mongodb.net/database?retryWrites=true&w=majority`
- `JWT_SECRET`: Use a strong, random string (at least 32 characters)
- `PORT`: Optional, defaults to 4000

### Frontend Environment Variables

Create a `.env` file in the `frontend/` directory:

```env
REACT_APP_BACKEND_URL=http://localhost:4000
```

**Important Notes:**
- `REACT_APP_BACKEND_URL`: The URL where your backend API is accessible
  - Local development: `http://localhost:4000`
  - Production: `https://your-backend-domain.com`

## Docker Compose Deployment

### Quick Start

1. **Set up environment variables:**

   Create a `.env` file in the project root (optional, for docker-compose):
   ```env
   MONGO_URI=mongodb://mongo:27017/tic-tac-toe
   JWT_SECRET=your-jwt-secret-key
   REACT_APP_BACKEND_URL=http://localhost:4000
   ```

2. **Build and start all services:**
   ```bash
   docker-compose up --build
   ```

3. **Access the application:**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:4000
   - Swagger Docs: http://localhost:4000/api-docs
   - MongoDB: localhost:27017

### Production Deployment

1. **Update environment variables** in `docker-compose.yml` or use a `.env` file

2. **Build and start in detached mode:**
   ```bash
   docker-compose up -d --build
   ```

3. **View logs:**
   ```bash
   docker-compose logs -f
   ```

4. **Stop services:**
   ```bash
   docker-compose down
   ```

## Kubernetes Deployment

### Prerequisites

- Kubernetes cluster running
- kubectl configured to access your cluster
- Container registry (Docker Hub, GCR, ECR, etc.) to push images

### Step 1: Build and Push Docker Images

1. **Build backend image:**
   ```bash
   cd backend
   docker build -t your-registry/tictactoe-backend:latest .
   docker push your-registry/tictactoe-backend:latest
   ```

2. **Build frontend image:**
   ```bash
   cd frontend
   docker build --build-arg REACT_APP_BACKEND_URL=http://backend-service:4000 -t your-registry/tictactoe-frontend:latest .
   docker push your-registry/tictactoe-frontend:latest
   ```

3. **Update image names** in `kubernetes/backend-deployment.yaml` and `kubernetes/frontend-deployment.yaml`

### Step 2: Create Kubernetes Secrets

1. **Create secrets file** (based on `kubernetes/secrets.yaml.example`):
   ```bash
   kubectl create secret generic tictactoe-secrets \
     --from-literal=mongo-uri='your-mongodb-connection-string' \
     --from-literal=jwt-secret='your-jwt-secret-key'
   ```

   Or create a `secrets.yaml` file and apply it:
   ```bash
   kubectl apply -f kubernetes/secrets.yaml
   ```

### Step 3: Deploy to Kubernetes

1. **Apply ConfigMap:**
   ```bash
   kubectl apply -f kubernetes/configmap.yaml
   ```

2. **Deploy backend:**
   ```bash
   kubectl apply -f kubernetes/backend-deployment.yaml
   kubectl apply -f kubernetes/backend-service.yaml
   ```

3. **Deploy frontend:**
   ```bash
   kubectl apply -f kubernetes/frontend-deployment.yaml
   kubectl apply -f kubernetes/frontend-service.yaml
   ```

4. **Check deployment status:**
   ```bash
   kubectl get deployments
   kubectl get services
   kubectl get pods
   ```

5. **Get frontend service URL:**
   ```bash
   kubectl get service frontend-service
   ```

### Step 4: Access the Application

- If using LoadBalancer: Get the external IP from `kubectl get service frontend-service`
- If using NodePort: Access via `<node-ip>:<node-port>`
- For local clusters (minikube): `minikube service frontend-service`

## Cloud Platform Deployment

### Vercel (Frontend)

1. **Install Vercel CLI:**
   ```bash
   npm i -g vercel
   ```

2. **Deploy from frontend directory:**
   ```bash
   cd frontend
   vercel
   ```

3. **Set environment variable:**
   - In Vercel dashboard: Settings → Environment Variables
   - Add: `REACT_APP_BACKEND_URL` = `https://your-backend-url.com`

### Render (Backend)

1. **Create a new Web Service** on Render
2. **Connect your repository**
3. **Set build command:** `cd backend && npm install`
4. **Set start command:** `cd backend && npm start`
5. **Add environment variables:**
   - `MONGO_URI`
   - `JWT_SECRET`
   - `PORT` (optional, defaults to 4000)

### AWS/GCP/Azure

For cloud platform deployments, refer to their respective documentation for:
- Container Registry setup
- Kubernetes cluster creation
- Load Balancer configuration
- SSL/TLS certificate setup

## Troubleshooting

### Backend Issues

**MongoDB Connection Failed:**
- Verify `MONGO_URI` is correct
- Check MongoDB is accessible from your deployment environment
- For Docker: Ensure MongoDB service is running and network is configured

**JWT Authentication Errors:**
- Verify `JWT_SECRET` is set and consistent
- Ensure secret is strong enough (32+ characters)

### Frontend Issues

**API Calls Failing:**
- Verify `REACT_APP_BACKEND_URL` is set correctly
- Check CORS settings on backend
- Ensure backend is accessible from frontend domain

**Build Errors:**
- Ensure all environment variables are set before build
- React environment variables must start with `REACT_APP_`

### Docker Issues

**Port Already in Use:**
- Change port mappings in `docker-compose.yml`
- Or stop the service using the port

**Build Fails:**
- Check Dockerfile syntax
- Ensure all dependencies are listed in package.json
- Clear Docker cache: `docker system prune -a`

### Kubernetes Issues

**Pods Not Starting:**
- Check pod logs: `kubectl logs <pod-name>`
- Verify secrets are created: `kubectl get secrets`
- Check resource limits

**Services Not Accessible:**
- Verify service selectors match deployment labels
- Check service type (ClusterIP vs LoadBalancer)
- Verify port mappings

## Security Best Practices

1. **Never commit `.env` files or `secrets.yaml` to version control**
2. **Use strong, random JWT secrets**
3. **Enable HTTPS in production**
4. **Use MongoDB Atlas or secure MongoDB instances**
5. **Implement rate limiting on API endpoints**
6. **Regularly update dependencies**
7. **Use Kubernetes secrets for sensitive data**
8. **Implement proper CORS policies**

## Monitoring and Logs

### Docker Compose
```bash
docker-compose logs -f [service-name]
```

### Kubernetes
```bash
kubectl logs -f deployment/backend-deployment
kubectl logs -f deployment/frontend-deployment
```

## Next Steps

- Set up CI/CD pipelines (GitHub Actions, Jenkins)
- Configure monitoring (Prometheus, Grafana)
- Set up automated backups for MongoDB
- Implement health checks
- Configure auto-scaling for Kubernetes

---

For questions or issues, please refer to the main README.md or open an issue in the repository.

