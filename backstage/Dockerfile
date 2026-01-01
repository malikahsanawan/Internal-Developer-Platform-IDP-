FROM node:18-alpine AS builder

WORKDIR /app

# Copy package files
COPY package.json yarn.lock ./
RUN yarn install --frozen-lockfile

# Copy source code
COPY . .

# Build the application
RUN yarn workspace @backstage/app-defaults build

FROM node:18-alpine

WORKDIR /app

# Copy built files
COPY --from=builder /app/packages/app/dist ./packages/app/dist
COPY --from=builder /app/packages/backend/dist ./packages/backend/dist
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/package.json ./package.json

# Expose port
EXPOSE 7007

# Start the application
CMD ["yarn", "workspace", "backend", "start"]

