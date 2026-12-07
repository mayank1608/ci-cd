FROM node:20-alpine as build

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN npm run build

FROM nginx:alpine

COPY --from=build /app/build /usr/share/nginx/html

EXPOSE 80

CMD ["nginx","-g","daemon off;"]


# Build angular/react app image cmd for Local Testing
#docker build \
#-t myweb:v1 .

# Run the generated Image cmd
#docker run -p 3000:80 myweb:v1

# Runs on url: http://localhost:3000