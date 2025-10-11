# Use Node.js 22.x for Lambda dev
FROM node:22

WORKDIR /workspace

# Copy package files first for layer caching
COPY package.json package-lock.json ./

# Install dependencies (including devDeps for linting)
RUN npm ci

# Copy source code
COPY src ./src

# Default command: open a shell for interactive use
CMD [ "bash" ]
