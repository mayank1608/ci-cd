# ==========================================
# Build Angular
# ==========================================
FROM node:20-alpine as build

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

# 'my-angular-app' with app name in angular.json	
COPY --from=build \
/app/dist/my-angular-app \
/usr/share/nginx/html

EXPOSE 80

CMD ["nginx","-g","daemon off;"]

# Build web app Image cmd for Local Testing
#docker build \
#-t myweb:v1 .

# Run the generated Image cmd
docker run -p 3000:80 myweb:v1

# Runs on url: http://localhost:3000