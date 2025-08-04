# librechat-with-libsecret.Dockerfile  (3 lines of real work)
FROM ghcr.io/danny-avila/librechat-dev:latest

USER root
RUN apk add --no-cache libsecret       # adds libsecret-1.so.0 (~3 MB)

USER node                               # restore expected user
# DO NOT add CMD / EXPOSE / ENV; inherit everything from the base image
