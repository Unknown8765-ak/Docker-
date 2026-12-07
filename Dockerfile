# Use Node.js base image
FROM node:24-alpine

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci --omit=dev

# Copy application source
COPY src/ ./src/

# Expose application port
EXPOSE 3000

# Start application
CMD ["node", "src/index.js"]