#stage 1
FROM node:latest@sha256:7cac8c49096be811e6fd4b965ace0998580f863837b09ad882cc236c461ac48a as node
WORKDIR /app
COPY sample .
RUN npm install
RUN npm run build --prod

#stage 2
FROM nginx:alpine@sha256:6fab99ef26a305476666eb5242a0788a80535ebca4542d519fe07eeac057b664
COPY --from=node /app/dist/sample /usr/share/nginx/html
EXPOSE 80
