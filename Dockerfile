# Step 1: Use the official lightweight Nginx image
FROM nginx:alpine

# Step 2: Copy your static web files into the default Nginx public directory
COPY index.html /usr/share/nginx/html/
COPY style.css /usr/share/nginx/html/
COPY logo.png /usr/share/nginx/html/
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Step 3: Expose port 80 so Render can direct web traffic to it
EXPOSE 80

# Step 4: Start Nginx in the foreground so the Docker container stays active
CMD ["nginx", "-g", "daemon off;"]