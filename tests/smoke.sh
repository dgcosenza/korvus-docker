#!/usr/bin/env bash
# Smoke test for dgcosenza/korvus.
# Verifies rootless + read-only + cap_drop ALL execution (uid/gid 10001):
#   1. Default ENTRYPOINT/CMD (--help) under --network none --read-only --cap-drop ALL.
#   2. Non-root UID/GID 10001, WORKDIR /home/korvus, korvus version matching
#      EXPECTED_VERSION, korvus --help and korvus exporter --help succeeding,
#      and bundled MIT license and third-party notices under /usr/share/doc/korvus-notices/.
#   3. Built-in Docker HEALTHCHECK passing under --network none --read-only
#      --cap-drop ALL --security-opt no-new-privileges:true.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/korvus:latest}}"
EXPECTED_VERSION="${EXPECTED_VERSION:-}"
NAME="${NAME:-korvus-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Verify default ENTRYPOINT/CMD (--help) under --network none --read-only --cap-drop ALL"
HELP_OUT="$(docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  "$IMAGE")"
grep -qF "korvus" <<< "$HELP_OUT"
grep -qF "all" <<< "$HELP_OUT"
grep -qF "configmap" <<< "$HELP_OUT"
grep -qF "exporter" <<< "$HELP_OUT"
grep -qF "version" <<< "$HELP_OUT"

echo "== 2. Verify korvus exporter --help under --network none --read-only --cap-drop ALL"
EXPORTER_HELP_OUT="$(docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  "$IMAGE" exporter --help)"
grep -qF "exporter-addr" <<< "$EXPORTER_HELP_OUT"
grep -qF "exporter-interval" <<< "$EXPORTER_HELP_OUT"
grep -qF "exporter-metrics-path" <<< "$EXPORTER_HELP_OUT"

echo "== 3. Verify rootless UID/GID 10001, WORKDIR, korvus version, and bundled notices"
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  -e EXPECTED_VERSION="$EXPECTED_VERSION" \
  --entrypoint bash \
  "$IMAGE" -euxc '
    test "$(id -u)" = "10001"
    test "$(id -g)" = "10001"
    test "$(pwd)" = "/home/korvus"

    KORVUS_VER="$(korvus version)"
    echo "$KORVUS_VER"
    if [ -n "${EXPECTED_VERSION}" ]; then
      printf "%s\n" "$KORVUS_VER" | grep -qF "v${EXPECTED_VERSION#v}"
    else
      printf "%s\n" "$KORVUS_VER" | grep -qE "v[0-9]+\.[0-9]+\.[0-9]+"
    fi

    korvus --help >/dev/null
    korvus exporter --help >/dev/null

    test -r /usr/share/doc/korvus-notices/LICENSE
    grep -qF "MIT License" /usr/share/doc/korvus-notices/LICENSE
    test -r /usr/share/doc/korvus-notices/THIRD-PARTY-NOTICES.md
    grep -qF "Daniel G. Cosenza from FNX Labs" /usr/share/doc/korvus-notices/THIRD-PARTY-NOTICES.md
  '

echo "== 4. Verify image HEALTHCHECK under hardened flags"
HC_TEST="$(docker image inspect --format='{{json .Config.Healthcheck.Test}}' "$IMAGE")"
echo "Configured HEALTHCHECK: ${HC_TEST}"
grep -qF '"/usr/local/bin/korvus","version"' <<< "$HC_TEST"

docker run -d --name "$NAME" \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --health-interval=2s \
  --health-start-period=1s \
  --health-timeout=5s \
  --health-retries=3 \
  --entrypoint sleep \
  "$IMAGE" 60 >/dev/null

for _ in $(seq 1 20); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker inspect -f '{{json .State.Health}}' "$NAME" >&2 || true; exit 1; }
  sleep 2
done
test "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = "healthy"
test "$(docker inspect -f '{{.State.Running}}' "$NAME")" = "true"
test "$(docker exec "$NAME" id -u)" = "10001"
test "$(docker exec "$NAME" id -g)" = "10001"
echo "Smoke test passed."
