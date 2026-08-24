# Use Node.js
FROM node:22-alpine

# Create application directory
WORKDIR /app

# Copy package files first
COPY package*.json ./

# Install dependencies
RUN npm ci

# Copy backend source code
COPY . .

# Backend port
EXPOSE 5000

# Start the application
CMD ["npm", "start"]
