#!/bin/bash
# User data script for Docker Hub static website deployment

exec > >(tee /var/log/user-data.log|logger -t user-data -s 2>/dev/console) 2>&1

echo "=== Starting Docker Hub Static Website Deployment ==="
echo "Time: $(date)"
echo "Docker Image: ${docker_image}"
echo "App Port: ${app_port}"

# Update system
echo "Updating system packages..."
yum update -y

# Install Docker
echo "Installing Docker..."
amazon-linux-extras install docker -y

# Start Docker service
echo "Starting Docker service..."
systemctl start docker
systemctl enable docker

# Add ec2-user to docker group
usermod -a -G docker ec2-user

# Wait for Docker to be ready
echo "Waiting for Docker to be ready..."
sleep 20

# Stop any existing container
echo "Stopping any existing containers..."
docker stop app || true
docker rm app || true

# Pull and run your Docker Hub image directly
echo "Pulling Docker image: ${docker_image}"
docker pull ${docker_image}

# Run your Docker Hub container
echo "Starting Docker container from your image..."
docker run -d \
  --name app \
  -p 0.0.0.0:${app_port}:80 \
  --restart unless-stopped \
  ${docker_image}

# Wait for container to start
echo "Waiting for container to initialize..."
sleep 15

# Verify deployment
echo "=== Deployment Verification ==="
echo "Running containers:"
docker ps

echo "Container logs:"
docker logs app

echo "Testing application..."
if curl -f http://localhost:${app_port} > /dev/null 2>&1; then
    echo "✅ SUCCESS: Your Docker Hub image is running correctly!"
    echo "🌐 Your website is available at: http://$(curl -s http://169.254.169.254/latest/meta-data/public-ipv4):${app_port}"
else
    echo "❌ ERROR: Application failed to start"
    echo "Check the container logs above for details"
fi

echo "=== Docker Hub deployment completed at $(date) ==="