FROM nginx:1.21-alpine

# Set working directory
WORKDIR /usr/share/nginx/html

# Remove default nginx static content
RUN rm -rf ./*

# Copy custom nginx configuration
COPY nginx.conf /etc/nginx/nginx.conf

# Copy application files
COPY index.html .
COPY styles.css .

# Add healthcheck
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget --quiet --tries=1 --spider http://localhost/health || exit 1

# Create health endpoint
RUN echo "OK" > health

# Expose port
EXPOSE 80

# Labels for metadata
LABEL maintainer="your-email@example.com"
LABEL version="1.0"
LABEL description="Sample application for ECS/Fargate deployment"

# Run nginx
CMD ["nginx", "-g", "daemon off;"]
