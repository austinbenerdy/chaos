FROM docker.io/library/nginx:1.30.9-alpine

# The image's entrypoint turns templates into /etc/nginx/conf.d/*.conf at startup.
COPY default.conf.template /etc/nginx/templates/default.conf.template

# Fills in NGINX_LOCAL_RESOLVERS, so nginx follows containers whose IP
# changes after a rebuild.
ENV NGINX_ENTRYPOINT_LOCAL_RESOLVERS=1
