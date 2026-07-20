# Containerized Cloud Engineer Portfolio

A foundational infrastructure project demonstrating the core principles of Docker containerization by deploying a static asset web server.

## Architecture Blueprint
* **Web Server Engine:** Lightweight Nginx (Alpine Linux distribution).
* **Delivery Mechanism:** Custom `Dockerfile` that layers application code on top of the web server base image.
* **Network Binding:** Explicit port mapping (8080:80) to expose the isolated container runtime to the local host machine network.

## Deployment Script
```bash
# Build the Docker image from the Dockerfile instructions
docker build -t my-azure-portfolio .

# Execute the container instance in detached mode, exposing port 8080
docker run -d -p 8080:80 --name portfolio-container my-azure-portfolio
