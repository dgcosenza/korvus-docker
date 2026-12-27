# syntax=docker/dockerfile:1.7

ARG GO_BASE=golang:1.27.5-trixie@sha256:9e90ede802d84ae4c908cea5ebd9751386bd5c925d94e51c45b38844341e4e50
ARG DEBIAN_BASE=debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
ARG KORVUS_VERSION=1.0.0
ARG KORVUS_COMMIT=6a7fd97e27c9ccdfa3192ff8886893a28aa55e49

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/korvus-docker"

# ---- Stage 1: compile Korvus from pinned dgcosenza/korvus Go source --------
FROM ${GO_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG KORVUS_VERSION
ARG KORVUS_COMMIT=""
ARG TARGETOS=linux
ARG TARGETARCH

WORKDIR /src

RUN set -eux; \
    git clone --depth 1 --branch "v${KORVUS_VERSION}" https://github.com/dgcosenza/korvus.git /src; \
    if [ -n "${KORVUS_COMMIT}" ]; then \
        ACTUAL_COMMIT="$(git -C /src rev-parse HEAD)"; \
        test "${ACTUAL_COMMIT}" = "${KORVUS_COMMIT}"; \
    fi; \
    rm -rf /src/.git; \
    GOTOOLCHAIN=local CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath \
            -ldflags="-s -w -X github.com/dgcosenza/korvus/pkg/utils.Version=${KORVUS_VERSION}" \
            -o /out/korvus .; \
    install -d /opt/notices; \
    install -m 0644 /src/LICENSE /opt/notices/LICENSE; \
    install -m 0644 /src/THIRD-PARTY-NOTICES.md /opt/notices/THIRD-PARTY-NOTICES.md

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /usr/share/man/* /usr/share/info/*; \
    groupadd --gid 10001 korvus; \
    useradd --uid 10001 --gid 10001 --home-dir /home/korvus --create-home --shell /usr/sbin/nologin korvus; \
    chmod 0755 /home/korvus

COPY --from=builder /out/korvus /usr/local/bin/korvus
COPY --from=builder /opt/notices/ /usr/share/doc/korvus-notices/

RUN set -eux; \
    /usr/local/bin/korvus version

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG KORVUS_VERSION
ARG KORVUS_COMMIT=""
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC

WORKDIR /home/korvus
EXPOSE 8080/tcp

USER 10001:10001

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/usr/local/bin/korvus", "version"]

ENTRYPOINT ["korvus"]
CMD ["--help"]

LABEL org.opencontainers.image.title="Korvus (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Korvus Kubernetes orphaned resource scanner and Prometheus exporter compiled from Go source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/korvus" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${KORVUS_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.korvus.upstream_version="${KORVUS_VERSION}" \
      io.github.dgcosenza.korvus.upstream_commit="${KORVUS_COMMIT}"
