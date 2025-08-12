# Use Ubuntu as the base image
FROM ubuntu:latest

# Update package list and install Apache
RUN apt update && apt install apache2 -y

# Create custom index.html
RUN echo "This is for deployment of minikube cluster" > /var/www/html/index.html

# Expose port 80
EXPOSE 80

# Start Apache in the foreground
CMD ["/usr/sbin/apache2ctl", "-D", "FOREGROUND"]


