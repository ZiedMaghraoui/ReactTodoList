# Build the React app
FROM node:20-slim AS build

WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Serve with nginx
FROM nginx:alpine
COPY --from=build /app/build /usr/share/nginx/html

# Expose nginx’s default port
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
