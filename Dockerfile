FROM node:20
EXPOSE 4545
WORKDIR /app
COPY package.json package-lock.json .
RUN npm install
COPY . .
ENTRYPOINT npm run start
