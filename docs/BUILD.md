# Building from source

Maintained by **Daniel G. Cosenza from FNX Labs**. Back to the [README](https://github.com/dgcosenza/korvus-docker#readme).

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

| Build Arg | Default | Purpose |
| --- | --- | --- |
| `GO_BASE` | `golang:1.27.5-trixie@sha256:<digest>` (pinned in `Dockerfile`) | Official Go builder base on Debian 13. |
| `DEBIAN_BASE` | `debian:trixie-slim@sha256:<digest>` (pinned in `Dockerfile`) | Official Debian 13 slim runtime base. |
| `KORVUS_VERSION` | `1.0.0` | Upstream `dgcosenza/korvus` release version (tag `v${KORVUS_VERSION}`). |
| `KORVUS_COMMIT` | `6a7fd97e27c9ccdfa3192ff8886893a28aa55e49` | Pinned upstream commit SHA verified after shallow tag clone. |
| `IMAGE_CREATED` | `""` | RFC 3339 UTC build timestamp. |
| `IMAGE_REVISION` | `""` | Packaging repository Git SHA. |
| `IMAGE_SOURCE` | `https://github.com/dgcosenza/korvus-docker` | Source URL for OCI labels. |

**Multi-stage build:** (1) `builder` clones `https://github.com/dgcosenza/korvus.git` at `v${KORVUS_VERSION}`, verifies `KORVUS_COMMIT` when provided, compiles a static Go binary (`CGO_ENABLED=0`, `-trimpath`, `-ldflags="-s -w"`), and stages `LICENSE` and `THIRD-PARTY-NOTICES.md`; (2) `os-base` upgrades Debian 13 (`apt-get upgrade`), installs `ca-certificates` and `tzdata`, strips apt lists and man/info pages (preserving Debian copyright notices), creates rootless user `korvus` (`10001:10001`), copies `/usr/local/bin/korvus` and `/usr/share/doc/korvus-notices/`, and verifies `/usr/local/bin/korvus version`; (3) final `FROM scratch` stage flattens the rootfs for 100% Dive efficiency (`0 B` waste) and runs as `USER 10001:10001`.
