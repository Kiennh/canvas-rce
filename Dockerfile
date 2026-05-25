FROM node:18.20.4-alpine
WORKDIR /var/src/app
RUN apk add --no-cache git
COPY . /var/src/app
RUN npm install --production
ENTRYPOINT [ "npm", "run", "start" ]

