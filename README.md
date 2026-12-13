# ultron-mirror

Container image with the tools for the Home Assistant config mirror: bash, git, openssh, jq,
rsync, inotify-tools, gitleaks and busybox `httpd` (for its metrics), on Alpine. It runs as a sidecar in the HA pod on the jarvis
cluster and commits HA's `/config` to the private `ultron` repo.

The sync script and its configuration are not here: they live in the homeops repo
(`flux/apps/base/ha-core/mirror/`), mounted from a ConfigMap. This image changes only when a tool
does.

Image: `ghcr.io/tiesmaster/ultron-mirror`. Pushes to `main` publish `latest` and `sha-<commit>`;
a semver tag (`0.1.0`) publishes that version, which is what homeops pins.
