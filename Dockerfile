FROM zenika/alpine-chrome:latest

USER root

RUN apk add --no-cache \
    fontconfig \
    font-noto \
    font-noto-cjk \
    font-noto-emoji \
    ttf-dejavu \
 && fc-cache -f

USER chrome
