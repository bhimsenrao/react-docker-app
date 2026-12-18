
# Stage 1: Build React application
FROM node:22-alpine AS build

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy React source code
COPY . .

# Generate production build
RUN npm run build


# Stage 2: Run using Nginx
FROM nginx:alpine

# Copy React production files into Nginx
COPY --from=build /app/dist /usr/share/nginx/html

# Expose web application port
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
