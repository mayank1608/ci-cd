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