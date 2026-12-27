# Changelog

All notable changes to `dgcosenza/korvus` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [1.0.0] - 2026-12-27

### Automated Daily Build
- Verified components: Korvus `1.0.0`, Korvus Commit `6a7fd97e27c9`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/korvus@sha256:8fbe21ca563bd18a70dd4227384d1988d3bb1cc9a329212e279a4e3b5eb91b06` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [1.0.0] - 2026-12-26

### Initial Hardened Multi-Arch Release
- Added hardened, source-built, rootless multi-arch (`linux/amd64`, `linux/arm64`) Korvus (`1.0.0`) image on Debian 13 (`trixie-slim`).
- Compiled from pinned `dgcosenza/korvus` Go source (`CGO_ENABLED=0`, `-trimpath`, `-ldflags="-s -w"`), minimal runtime packages (`ca-certificates`, `tzdata`), native `USER 10001:10001` (`korvus`), `WORKDIR /home/korvus`, `EXPOSE 8080/tcp`, and flattened `FROM scratch` final stage for 100% Dive efficiency.
- Enabled daily automated builds with Trivy + Grype 0-CVE hard gates, Dive efficiency gate (`>= 95%`), Cosign OIDC signatures, SPDX + CycloneDX SBOM attestations, SLSA Build L3 provenance, and 3-registry parity (Docker Hub, GHCR, GitLab).
