# Blocks Release build: static site, served by nginx on port 8080
FROM nginxinc/nginx-unprivileged:1.29-alpine

# passed by Blocks Release (the environment name); this static site has no per-environment config
ARG ci_build=dev

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/
COPY assets /usr/share/nginx/html/assets

EXPOSE 8080
