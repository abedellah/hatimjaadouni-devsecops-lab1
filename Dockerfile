FROM node:20-alpine
WORKDIR /app
COPY app.js config.js ./
USER node
EXPOSE 3000
CMD ["node", "app.js"]
