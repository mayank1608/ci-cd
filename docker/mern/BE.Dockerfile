# base image
FROM node:20-alpine

# set working directory
WORKDIR /app

#copy dependency file to root folder
COPY package*.json ./

RUN npm ci --omit=dev
# OR
# RUN npm ci --only=production

COPY . .

EXPOSE 5000

# Run the web service on container startup.
CMD ["npm","start"]


# Build backend image cmd for Local Testing
#docker build \
#-t myapi:v1 \
#-f Dockerfile .

# Run the generated Image cmd
#docker run -p 5000:5000 myapi:v1

# Runs on url: http://localhost:5000/swagger