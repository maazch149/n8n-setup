# Use official Node image
FROM node:18-bullseye

# Install n8n globally
RUN npm install -g n8n

# Create app folder
WORKDIR /data

# Expose port
EXPOSE 5678

# Environment variables
ENV N8N_BASIC_AUTH_ACTIVE=true
ENV N8N_BASIC_AUTH_USER=admin
ENV N8N_BASIC_AUTH_PASSWORD=1122
ENV N8N_PORT=5678
ENV N8N_HOST=0.0.0.0
ENV N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=true

# Start n8n
CMD ["n8n", "start"]
