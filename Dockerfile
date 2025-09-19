# Use a lightweight Nginx base image
FROM nginx:alpine

# Copy your website files from the local directory to the Nginx public directory
COPY . /usr/share/nginx/html
