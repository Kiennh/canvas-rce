FROM node:18.20.4-alpine
WORKDIR /var/src/app
RUN mkdir -p /var/src/app
COPY . /var/src/app
RUN npm install --production
RUN npm audit fix --force
ENTRYPOINT [ "npm", "run", "start" ]

