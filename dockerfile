# Stage 1: Build the React app
FROM node:20-alpine AS build-stage
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Stage 2: Serve the app with NGINX
FROM nginx:stable-alpine
# Copy the build output from the first stage
COPY --from=build-stage /app/dist /usr/share/nginx/html
# Copy a custom nginx config (we will create this next)
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]