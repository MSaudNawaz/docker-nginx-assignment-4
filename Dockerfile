FROM ubuntu:latest

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends nginx \
    && rm -rf /var/lib/apt/lists/* \
    && rm -f /etc/nginx/sites-enabled/default

COPY index.html /var/www/mysite/index.html
COPY mysite.conf /etc/nginx/conf.d/mysite.conf

RUN nginx -t
EXPOSE 80
ENTRYPOINT ["nginx", "-g", "daemon off;"]
