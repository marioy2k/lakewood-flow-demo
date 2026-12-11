FROM caddy:2-alpine
COPY index.html /srv/index.html
COPY app.js /srv/app.js
COPY demo.js /srv/demo.js
COPY style.css /srv/style.css
EXPOSE 8080
CMD ["caddy","file-server","--root","/srv","--listen",":8080"]
