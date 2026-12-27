# Security policy

Maintainer: Daniel G. Cosenza from FNX Labs.

## Supported versions

Only the `latest`, current `<major>`, and newest `<version>` tags are supported. The image is rebuilt daily from `debian:trixie-slim` with a full `apt-get upgrade`, the latest stable Go toolchain on Debian 13, and the latest stable release of `dgcosenza/korvus`.

## Reporting a vulnerability

Open a private security advisory at
<https://github.com/dgcosenza/korvus-docker/security/advisories/new>. Please do not open a public issue for an undisclosed vulnerability.

## What this repository covers

This repository owns the packaging layer: the Dockerfile, healthcheck, smoke tests, CI workflow, and published tags. Vulnerabilities in Korvus itself should also be reported privately via <https://github.com/dgcosenza/korvus/security/advisories/new>.

## Scanning and gates

* **Trivy:** the build fails on any fixable vulnerability of **any severity** across OS packages and Go modules. Full reports are attached as 90-day artifacts and SARIF results are uploaded to GitHub code scanning.
* **Grype:** runs as a blocking gate (`--only-fixed --fail-on negligible`, all severities) against the Syft SPDX SBOM, with reports archived for 90 days.
* **SBOM & Provenance:** SPDX and CycloneDX SBOMs are generated with Syft, attested with keyless Cosign OIDC, and backed by SLSA Build Level 3 provenance.
* **Least-privilege runtime:** runs as `korvus` (`10001:10001`), verified with `--network none`, `--read-only`, `--cap-drop ALL`, and `--security-opt no-new-privileges:true`, with the Go compiler and source tree excluded from the final image.

## Hardening recommendations

* Pin CI/CD and production references by `@sha256:<digest>`.
* Run with `--read-only`, `--cap-drop ALL`, and `--security-opt no-new-privileges:true`, mounting kubeconfig files read-only (`:ro`).
* In Kubernetes, run with a least-privilege read-only `Role` / `ClusterRole` (`["get", "list"]`) and avoid granting `secrets` read access unless Secret scanning is explicitly required.
* Bind the Prometheus exporter to `127.0.0.1:8080` or an internal cluster network policy rather than exposing `/metrics` publicly.
