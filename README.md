# Korvus for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/korvus-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/korvus-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/korvus-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/korvus-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/korvus-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/korvus-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/korvus-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/korvus-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/korvus-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/korvus-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/korvus-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/korvus-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18820/badge)](https://www.bestpractices.dev/projects/18820)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fkorvus%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/korvus-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fkorvus%2Fsupply-chain.json)](https://github.com/dgcosenza/korvus-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fkorvus%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/korvus-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/korvus-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/korvus-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/korvus-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/korvus-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/korvus-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/korvus-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/korvus-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/korvus-docker?label=version&logo=github)](https://github.com/dgcosenza/korvus-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/korvus-docker?label=released&logo=github)](https://github.com/dgcosenza/korvus-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/korvus-docker?logo=github)](https://github.com/dgcosenza/korvus-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/korvus?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/korvus)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/korvus/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/korvus)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/korvus-docker/pkgs/container/korvus)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/korvus-docker/blob/main/LICENSE)
[![Upstream License: MIT](https://img.shields.io/badge/upstream-MIT-green?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/korvus/blob/main/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/korvus-docker?logo=github)](https://github.com/dgcosenza/korvus-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Observability & Alerts):** FNX Labs Kubernetes orphaned-resource scanner, CLI, and Prometheus exporter that detects unused ConfigMaps, Secrets, Services, PVCs, and workloads across clusters.

A hardened, source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Korvus](https://github.com/dgcosenza/korvus), the fast, hardened Kubernetes orphaned resource scanner and Prometheus exporter (independent MIT fork of `yonahd/kor`). Compiled natively as a static Go binary (`CGO_ENABLED=0`) from pinned `dgcosenza/korvus` source and copied into a minimal flattened runtime stage. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/korvus`](https://hub.docker.com/r/dgcosenza/korvus)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/korvus`](https://github.com/dgcosenza/korvus-docker/pkgs/container/korvus) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/korvus`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Packaging Repository:** [`dgcosenza/korvus-docker`](https://github.com/dgcosenza/korvus-docker)
- **Upstream Application:** [`dgcosenza/korvus`](https://github.com/dgcosenza/korvus) (`MIT`, forked from [`yonahd/kor`](https://github.com/yonahd/kor))

---

## Overview

`dgcosenza/korvus` compiles official releases of `dgcosenza/korvus` from verified Go source commits on `linux/amd64` and `linux/arm64`:

- **Cluster-wide API caching (`ClusterCache`):** Eliminates redundant Kubernetes API list calls across 24 supported resource types (`ConfigMaps`, `Secrets`, `Services`, `ServiceAccounts`, `Deployments`, `StatefulSets`, `DaemonSets`, `ReplicaSets`, `Pods`, `Jobs`, `HPAs`, `PDBs`, `Ingresses`, `NetworkPolicies`, `PVCs`, `PVs`, `StorageClasses`, `VolumeAttachments`, `PriorityClasses`, `Roles`, `RoleBindings`, `ClusterRoles`, `ClusterRoleBindings`, and `CRDs`).
- **Hardened Prometheus exporter:** Serves `/metrics`, `/healthz`, and `/readyz` on `:8080` with strict HTTP timeouts, graceful shutdown, and scrape self-monitoring metrics (`korvus_exporter_scrape_success`, `korvus_exporter_scrape_duration_seconds`).
- **Rootless & read-only rootfs ready:** Runs strictly as `USER 10001:10001` (`korvus`) with `WORKDIR /home/korvus`, verified with `--network none --read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Lean flattened runtime:** The Go toolchain and build cache are excluded from the final image; the runtime keeps only updated Debian 13 `ca-certificates`, `tzdata`, upstream license notices, and the static `/usr/local/bin/korvus` binary (`100%` Dive efficiency).
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Korvus | `1.0.0` |
| Korvus Commit | `6a7fd97e27c9` |
| Go | `1.27.5` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 42.3 MB, arm64: 41.6 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/korvus@sha256:31df34f051d14cdb78ef76f3baf9e1c4c9270a1d7b3d5a2c71c8dddbf573237e` |
| GHCR mirror | `ghcr.io/dgcosenza/korvus@sha256:31df34f051d14cdb78ef76f3baf9e1c4c9270a1d7b3d5a2c71c8dddbf573237e` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/korvus@sha256:31df34f051d14cdb78ef76f3baf9e1c4c9270a1d7b3d5a2c71c8dddbf573237e` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (17 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-146838`, `CVE-2026-154739`, `CVE-2026-154740`, `CVE-2026-159452`, `CVE-2026-16742` (+7 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/korvus`), **GHCR** (`ghcr.io/dgcosenza/korvus`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/korvus`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/korvus-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `1.0.0-20261226`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `1.0.0`) | Moving | Latest Debian 13 rebuild of that Korvus release. |
| `<major>` (e.g. `1`) | Moving | Latest verified release in the major track. |
| `latest` | Moving | Latest verified Korvus build. |

**Retention policy:** Floating tags (`latest`, `<major>`) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays. See [`RETENTION.md`](https://github.com/dgcosenza/korvus-docker/blob/main/RETENTION.md) and the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/korvus:1.0.0@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/korvus:1.0.0@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/korvus:1.0.0@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `korvus version`, `korvus --help`, `korvus exporter --help`, license notices, and `HEALTHCHECK` under `--network none --read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `korvus version`, `korvus --help`, `korvus exporter --help`, license notices, and `HEALTHCHECK` under `--network none --read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

### One-Shot Cluster Scan (Read-Only Kubeconfig)

Mount your kubeconfig read-only and scan all supported resources with reasons:

```bash
docker run --rm \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  -v "$HOME/.kube/config:/home/korvus/.kube/config:ro" \
  dgcosenza/korvus:latest all \
    --kubeconfig /home/korvus/.kube/config \
    --show-reason
```

### Preview Deletions Safely (`--dry-run`)

```bash
docker run --rm \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  -v "$HOME/.kube/config:/home/korvus/.kube/config:ro" \
  dgcosenza/korvus:latest configmap \
    --kubeconfig /home/korvus/.kube/config \
    --include-namespaces staging \
    --delete \
    --dry-run
```

### Run the Prometheus Exporter

```bash
docker run --rm \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  -v "$HOME/.kube/config:/home/korvus/.kube/config:ro" \
  -p 127.0.0.1:8080:8080 \
  dgcosenza/korvus:latest exporter \
    --kubeconfig /home/korvus/.kube/config \
    --exporter-interval 10m
```

### Hardened Docker Compose

See [`docker-compose.yml`](https://github.com/dgcosenza/korvus-docker/blob/main/docker-compose.yml) for a hardened Prometheus exporter setup:

```bash
docker compose up -d
```

---

## Configuration

### Paths, Ports & Environment

| Resource | Default | Purpose |
| --- | --- | --- |
| `/home/korvus` | `WORKDIR`, owner `korvus:korvus` (`10001:10001`) | Rootless home directory for read-only kubeconfig mounts |
| `8080/tcp` | Exposed HTTP port | Prometheus exporter listener (`/metrics`, `/healthz`, `/readyz`) |
| `KORVUS_EXPORTER_ADDR` / `EXPORTER_ADDR` | `:8080` | Exporter bind address |
| `KORVUS_EXPORTER_INTERVAL` / `EXPORTER_INTERVAL` | `10m` | Exporter scrape cadence (minimum `1m`) |
| `TZ` | `Etc/UTC` | Container timezone |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/usr/local/bin/korvus", "version"]
```

When deploying the Prometheus exporter inside Kubernetes, pair the container with HTTP probes against `GET /healthz` (liveness) and `GET /readyz` (readiness) on port `8080`.

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/korvus-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/korvus:latest

gh attestation verify oci://ghcr.io/dgcosenza/korvus:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/korvus-docker/blob/main/SECURITY.md) for vulnerability reporting and [`docs/TROUBLESHOOTING.md`](https://github.com/dgcosenza/korvus-docker/blob/main/docs/TROUBLESHOOTING.md) for operational guidance.

---

## Build Locally

See [`docs/BUILD.md`](https://github.com/dgcosenza/korvus-docker/blob/main/docs/BUILD.md) for all build arguments and multi-stage details:

```bash
git clone https://github.com/dgcosenza/korvus-docker.git
cd korvus-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/korvus:local \
  .

./tests/smoke.sh dgcosenza/korvus:local
```

---

## Support

See [`SUPPORT.md`](https://github.com/dgcosenza/korvus-docker/blob/main/SUPPORT.md) for community support channels and voluntary maintenance donations.

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/korvus-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application:** Korvus (`MIT`) - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/korvus-docker/blob/main/THIRD-PARTY-NOTICES.md) and [Korvus upstream license](https://github.com/dgcosenza/korvus/blob/main/LICENSE).
