# Assignment 4 • Docker practice

This image installs NGINX on `ubuntu:latest` and serves a static website on port 80. The Dockerfile removes Ubuntu’s default site and checks the NGINX configuration during the build.

| File | Role |
| --- | --- |
| Dockerfile | Builds the image and starts NGINX as the foreground process |
| index.html | Home page copied to /var/www/mysite/index.html |
| mysite.conf | Server block copied to /etc/nginx/conf.d/mysite.conf |

## Build and run

Run these commands on a machine with Git and Docker installed.

```bash
git clone https://github.com/MSaudNawaz/docker-nginx-assignment-4.git
cd docker-nginx-assignment-4
docker build -t nginx-mysite .
docker run --rm -d --name nginx-lab -p 127.0.0.1:8080:80 nginx-mysite
```

Open [the home page](http://127.0.0.1:8080/) on the Docker host. Port 8080 on the host forwards to port 80 in the container.

## Verify

```bash
docker exec nginx-lab nginx -t
curl -fsS http://127.0.0.1:8080/ | diff - index.html
curl -I http://127.0.0.1:8080/missing
```

A successful comparison prints no differences. The missing path should return HTTP 404.

The entrypoint uses `daemon off;` so NGINX stays in the foreground for the lifetime of the container. Stop and remove the test container with `docker stop nginx-lab`.
