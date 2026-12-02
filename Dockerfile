ARG BASE_IMAGE=us-east1-docker.pkg.dev/whitestack-public-docs/whitestack-public-docs/docs-gateway-base:20261130-231214
FROM ${BASE_IMAGE}

# ARG REPO_NAME

# RUN sed -i '/access_by_lua_file/d' /usr/local/openresty/nginx/conf/nginx.conf

COPY build /usr/local/openresty/nginx/html
# COPY --chmod=644 docker/nginx.conf /usr/local/openresty/nginx/conf/nginx.conf
# COPY build /usr/local/openresty/nginx/html/${REPO_NAME}
