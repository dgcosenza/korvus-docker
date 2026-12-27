# Changelog

All notable changes to `dgcosenza/korvus` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [1.0.0] - 2026-12-26

### Initial Hardened Multi-Arch Release
- Added hardened, source-built, rootless multi-arch (`linux/amd64`, `linux/arm64`) Korvus (`1.0.0`) image on Debian 13 (`trixie-slim`).
- Compiled from pinned `dgcosenza/korvus` Go source (`CGO_ENABLED=0`, `-trimpath`, `-ldflags="-s -w"`), minimal runtime packages (`ca-certificates`, `tzdata`), native `USER 10001:10001` (`korvus`), `WORKDIR /home/korvus`, `EXPOSE 8080/tcp`, and flattened `FROM scratch` final stage for 100% Dive efficiency.
- Enabled daily automated builds with Trivy + Grype 0-CVE hard gates, Dive efficiency gate (`>= 95%`), Cosign OIDC signatures, SPDX + CycloneDX SBOM attestations, SLSA Build L3 provenance, and 3-registry parity (Docker Hub, GHCR, GitLab).
