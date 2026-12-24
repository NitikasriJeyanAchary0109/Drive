FROM nginx:alpine

COPY ./web_app/index.html ./web_app/style.css /usr/share/nginx/html/

RUN sed -i 's/80;/3000;/g' /etc/nginx/conf.d/default.conf

EXPOSE 3000

CMD ["nginx", "-g", "daemon off;"]