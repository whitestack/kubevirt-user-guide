#!/bin/bash

REPO="us-east1-docker.pkg.dev/whitestack-public-docs/whitestack-public-docs"
NAME="whitecruiser-virtualization"
DOCKERFILE=Dockerfile
TAG="$(date -u +%Y%m%d-%H%M%S)"
# TAG="PROD"

mkdocs build -f mkdocs.yml -d build

docker buildx build --platform linux/amd64 -f "$DOCKERFILE" -t "$REPO/docs-$NAME:$TAG" --push .
# docker buildx build --platform linux/amd64 --build-arg REPO_NAME=$NAME -f "$DOCKERFILE" -t "$REPO/docs-$NAME:$TAG" --push .

gcloud run services update "docs-gateway-$NAME" \
    --image="$REPO/docs-$NAME:$TAG" \
    --region=us-east1 \
    --project=whitestack-public-docs

# docker run --rm -d -p 8080:8080 us-east1-docker.pkg.dev/whitestack-public-docs/whitestack-public-docs/docs-whitecruiser-virtualization:$TAG
