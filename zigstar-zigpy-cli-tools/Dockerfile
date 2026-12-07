FROM ghcr.io/home-assistant/base-python:3.13-alpine3.22

ARG BUILD_ARCH
ARG ZIGPY_CLI=2.0.0

COPY constraints.txt /tmp/constraints.txt

RUN \
    set -x \
    && pip3 install \
        --no-cache-dir \
        --prefer-binary \
        --constraint /tmp/constraints.txt \
        --find-links "https://wheels.home-assistant.io/musllinux/${BUILD_ARCH}/" \
        zigpy-cli=="${ZIGPY_CLI}"

COPY rootfs /

# use s6-overlay as init system
WORKDIR /
ENTRYPOINT ["/init"]
