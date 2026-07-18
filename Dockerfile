# Use the official Nginx Alpine image (Alpine is a highly compressed Linux distribution, great for keeping images small)
FROM nginx:alpine

# The Nginx image by default serves web files from /usr/share/nginx/html. 
# We are copying our local index.html into that exact path inside the container.
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80 so the container knows traffic is expected on this port
EXPOSE 80

# Note: We don't need a CMD instruction here because the base nginx image already 
# has a CMD built-in that starts the Nginx server in the background.

