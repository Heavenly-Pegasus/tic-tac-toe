# Use the official Node.js image as the base image (Node 18 for compatibility)
FROM node:18-alpine

# Set the working directory
WORKDIR /app

# Accept build arguments
ARG REACT_APP_BACKEND_URL
ENV REACT_APP_BACKEND_URL=$REACT_APP_BACKEND_URL

# Configure npm for better network handling
RUN npm config set fetch-timeout 300000 && \
    npm config set fetch-retries 5

# Copy the package.json and package-lock.json
COPY package*.json ./

# Install dependencies with increased timeout
RUN npm install --timeout=300000

# Copy the rest of the application code
COPY . .

# Build the application
RUN npm run build

# Use a lightweight web server for serving static files
FROM nginx:alpine
COPY --from=0 /app/build /usr/share/nginx/html

# Expose the default Nginx port
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
