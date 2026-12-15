FROM node:22-bookworm-slim
WORKDIR /app
COPY package*.json ./
COPY client/package*.json ./client/
COPY server/package*.json ./server/
RUN npm install
COPY . .
RUN npm run build
ENV NODE_ENV=production
ENV PORT=4000
ENV DB_PATH=/var/data/northstar.db
RUN mkdir -p /var/data
EXPOSE 4000
CMD ["npm","start"]
