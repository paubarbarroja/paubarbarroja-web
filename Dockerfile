FROM nginx:alpine

COPY index.html /usr/share/nginx/html/index.html
COPY favicon.svg /usr/share/nginx/html/favicon.svg
COPY cv.pdf /usr/share/nginx/html/cv.pdf
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
