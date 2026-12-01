FROM nginx:alpine

COPY --chmod=644 index.html /usr/share/nginx/html/index.html
COPY --chmod=644 favicon.svg /usr/share/nginx/html/favicon.svg
COPY --chmod=644 cv.pdf /usr/share/nginx/html/cv.pdf
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY security-headers.inc /etc/nginx/conf.d/security-headers.inc

EXPOSE 80
