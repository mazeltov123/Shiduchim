# Create image based on the official Node 6 image from the dockerhub
FROM node:12.18.3

# adding environment variables
ENV APP_ENV=production
ENV APP_PORT=80

# Create a directory where our app will be placed
RUN mkdir -p /usr/src/app

# Change directory so that our commands run inside this new directory
WORKDIR /usr/src/app

# Get all the code needed to run the app
COPY . .

# Install dependecies
RUN npm install

# Building application
RUN npm run build

# Expose the port the app runs in
EXPOSE 80

# Serve the app
CMD ["npm","run","start"]
