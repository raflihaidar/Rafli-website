    # Stage 1: Build the Vue.js application
    FROM node:lts-alpine AS build-stage
    WORKDIR /app
    COPY package*.json ./
    RUN npm ci
    COPY . .
    RUN npm run build

    # Stage 2: Serve the built application with Nginx
    FROM nginx:stable-alpine AS production-stage
    COPY --from=build-stage /app/dist /usr/share/nginx/html
    EXPOSE 80
    CMD ["nginx", "-g", "daemon off;"]
