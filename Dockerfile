# Use Node.js LTS image
FROM node:18

# Set working directory
WORKDIR /usr/src/app

# Copy package.json and install deps
COPY package*.json ./
RUN npm install --production

# Copy the rest of the source
COPY . .

# Run the app
CMD ["node", "src/redis.js"]
