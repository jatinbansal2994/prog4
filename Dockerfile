FROM node:18-alpine as build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm install
COPY . .

FROM node:18-alpine as production
WORKDIR /app
COPY --from=build /app ./
EXPOSE 3000
CMD ["node","index.js"]