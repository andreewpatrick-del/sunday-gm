FROM node:22-alpine
WORKDIR /app
COPY package.json server.js index.html icon.png manifest.webmanifest ./
ENV PORT=3000 DATA_DIR=/data
EXPOSE 3000
VOLUME ["/data"]
CMD ["node","server.js"]
