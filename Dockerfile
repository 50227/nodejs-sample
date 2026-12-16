FROM node:6.11-alpine

WORKDIR /app

COPY package.json ./
RUN npm config set registry https://registry.npmmirror.com \
 && npm config set strict-ssl false \
 && npm install --production

COPY . /app/

EXPOSE 3000
CMD ["npm", "start"]
