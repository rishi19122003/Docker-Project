FROM node:18-alpine

# Set working directory
WORKDIR /app

# Set non-sensitive environment variables
ENV PORT=5000
ENV NODE_ENV=production

# Copy package files
COPY server/package*.json ./

# Install dependencies
RUN npm install

# Copy server source code
COPY server/ ./

# Expose port
EXPOSE 5000

# Start the server
CMD ["npm", "start"]

