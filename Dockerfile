FROM ghcr.io/cybozu/ubuntu:24.04.20261221@sha256:64add424d06dc7fc71a99202954a1570a6bb9538e0eee53ecd5a0d6f2210d72d AS base

LABEL org.opencontainers.image.source=https://github.com/cybozu-go/website-operator

FROM base AS website-operator
ARG TARGETPLATFORM
COPY $TARGETPLATFORM/website-operator /
USER 1000:1000
ENTRYPOINT ["/website-operator"]

FROM base AS repo-checker
RUN apt-get update \
    && apt-get install -y --no-install-recommends git openssh-client \
    && rm -rf /var/lib/apt/lists/*
ARG TARGETPLATFORM
COPY $TARGETPLATFORM/repo-checker /
USER 1000:1000
ENTRYPOINT ["/repo-checker"]

FROM base AS ui
COPY ui/frontend/dist /dist
ARG TARGETPLATFORM
COPY $TARGETPLATFORM/website-operator-ui /
USER 1000:1000
ENTRYPOINT ["/website-operator-ui"]
