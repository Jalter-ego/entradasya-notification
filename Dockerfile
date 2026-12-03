FROM node:24-bookworm-slim
WORKDIR /app
COPY package.json ./
RUN npm install
COPY . .
RUN npm run build
ENV HOST=0.0.0.0
EXPOSE 3006
CMD ["npm", "start"]
