# STAGE 1 : BUILD 
FROM node:20-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
ARG BUILD_ID=local
ENV VITE_BUILD_ID=$BUILD_ID
COPY . .
RUN npm run build

#  STAGE 2 : PRODUCTION
FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80