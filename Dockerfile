FROM node:20-alpine

WORKDIR /app

COPY package*.json .

RUN npm install

COPY . .

EXPOSE 5173
HEALTHCHECK CMD wget -q --spider http://127.0.0.1:5173/ || exit 1
CMD [ "npm","run","dev" ]
