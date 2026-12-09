FROM node:22.24.0-alpine@sha256:2dcba0c1231f6aeb65339ab6c76a46f4c1e5f697de5a48243abdcbf50edbc498

# Install pnpm
RUN npm install -g pnpm

WORKDIR /intuition-mcp-server

# Copy package files first for better layer caching
COPY package*.json pnpm-lock.yaml ./

# Install dependencies
RUN pnpm install --frozen-lockfile

# Copy the rest of the application
COPY . .

# Build the application
RUN pnpm run build

# Expose the port that the server will run on
EXPOSE 3001

# Start the server
CMD ["pnpm", "run", "start:http"]