FROM nginx:1.27-alpine
COPY index.html /usr/share/nginx/html/index.html
COPY app.css /usr/share/nginx/html/app.css
COPY revision.css /usr/share/nginx/html/revision.css
COPY digitasi.css /usr/share/nginx/html/digitasi.css
COPY spatial.css /usr/share/nginx/html/spatial.css
COPY clean.css /usr/share/nginx/html/clean.css
COPY app.js /usr/share/nginx/html/app.js
COPY digitasi.js /usr/share/nginx/html/digitasi.js
COPY spatial.js /usr/share/nginx/html/spatial.js
COPY assets /usr/share/nginx/html/assets
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
