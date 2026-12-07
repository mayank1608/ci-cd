# ==========================================
# Build React
# ==========================================

FROM node:20-alpine AS build

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN npm run build

# ==========================================
# Nginx Runtime
# ==========================================

FROM nginx:stable-alpine

# copying nginx config file for routing
COPY nginx.conf /etc/nginx/conf.d/default.conf

COPY --from=build /app/build /usr/share/nginx/html

EXPOSE 80

CMD ["nginx","-g","daemon off;"]

# Build web app Image cmd for Local Testing
#docker build \
#-t myweb:v1 .

# Run the generated Image cmd
#docker run -p 3000:80 myweb:v1

# Runs on url: http://localhost:3000