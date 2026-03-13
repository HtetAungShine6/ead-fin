# Build frontend assets
FROM node:20-alpine AS frontend-builder

WORKDIR /app/TODO/todo_frontend

COPY TODO/todo_frontend/package*.json ./
RUN npm install

COPY TODO/todo_frontend/ ./
RUN npm run build

# Runtime image for backend + static frontend build
FROM node:20-alpine

WORKDIR /app/TODO/todo_backend

ENV NODE_ENV=production
ENV PORT=5000

COPY TODO/todo_backend/package*.json ./
RUN npm install --omit=dev

COPY TODO/todo_backend/ ./

# Ensure backend serves the built frontend from static/build
RUN mkdir -p static && rm -rf static/build
COPY --from=frontend-builder /app/TODO/todo_frontend/build ./static/build

EXPOSE 5000

CMD ["node", "server.js"]