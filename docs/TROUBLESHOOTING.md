# Troubleshooting

Maintained by **Daniel G. Cosenza from FNX Labs**. Back to the [README](https://github.com/dgcosenza/korvus-docker#readme).

- **Permission denied reading mounted kubeconfig:** The container runs as UID/GID `10001:10001` (`korvus`). Ensure the mounted kubeconfig file is readable by UID `10001` (or pass `--user "$(id -u):$(id -g)"` for local CLI invocations).
- **Namespace listing forbidden in namespace-scoped RBAC clusters:** Pass `--include-namespaces <ns1,ns2> --skip-namespace-validation` when running with namespace-only `Role`/`RoleBinding` permissions.
- **Secret scanning permission errors (`secrets is forbidden`):** Korvus does not require cluster-wide `secrets` access unless scanning unused Secrets. Either exclude Secrets by selecting specific resource subcommands (for example `korvus configmap,service,pvc`) or grant explicit read-only `get,list` RBAC on `secrets`.
- **Exporter `/readyz` returns `503 Service Unavailable`:** `/readyz` stays `503` until the initial cluster scrape succeeds, and reverts to `503` if a scrape encounters a Kubernetes API outage. Check container logs and the `korvus_exporter_scrape_success` metric on `/metrics`.
- **Using `--delete` in exporter mode:** Intentionally rejected. Exporter mode is strictly read-only; run deletions via the CLI with `--dry-run` first to preview exact actions.
- **Custom Slack webhook domain rejected:** Korvus enforces HTTPS and defaults to official Slack webhook hosts (`hooks.slack.com` and `hooks.slack-gov.com`). Pass `--slack-allow-custom-webhook-host` only when routing through an audited HTTPS proxy.
