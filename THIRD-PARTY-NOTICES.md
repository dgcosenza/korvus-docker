# Third-Party Notices

This repository's packaging, build scripts, and CI workflows are licensed under the **MIT License** by **Daniel G. Cosenza from FNX Labs** (see [`LICENSE`](LICENSE)).

The built OCI container image bundles and distributes the following open-source software under their respective licenses:

## Upstream Application

- **Korvus** (`dgcosenza/korvus`, independent fork of `yonahd/kor`)
  - Repository: https://github.com/dgcosenza/korvus
  - Upstream Origin: https://github.com/yonahd/kor (MIT License, Copyright (c) 2023-2026 Yonah Dissen and Kor contributors)
  - License: `MIT` (https://github.com/dgcosenza/korvus/blob/main/LICENSE)
  - In-image copies: `/usr/share/doc/korvus-notices/LICENSE` and `/usr/share/doc/korvus-notices/THIRD-PARTY-NOTICES.md`

## Base Operating System & Runtime Dependencies

- **Debian 13 (`trixie-slim`)** base packages (`ca-certificates`, `tzdata`, and core system runtime) and statically linked Go modules (`k8s.io/client-go`, `k8s.io/api`, `k8s.io/apimachinery`, `k8s.io/apiextensions-apiserver`, `github.com/prometheus/client_golang`, `github.com/spf13/cobra`, `github.com/olekukonko/tablewriter`, `github.com/fatih/color`, `sigs.k8s.io/yaml`, and transitive dependencies): Various open-source licenses (MIT, Apache-2.0, BSD-3-Clause, ISC, GPL, LGPL). Complete package inventory and license metadata are included in the published SPDX and CycloneDX SBOMs attached to every GitHub Release and OCI registry attestation.
