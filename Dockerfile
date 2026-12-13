# syntax=docker/dockerfile:1

# Tools for the Home Assistant config mirror sidecar (homeops: flux/apps/base/ha-core/mirror/).
# The sync script itself comes from a ConfigMap; this image only holds what it runs.

# Not packaged in Alpine: take the binary from the official image.
FROM ghcr.io/gitleaks/gitleaks:v8.30.1 AS gitleaks

FROM alpine:3.25
LABEL org.opencontainers.image.source="https://github.com/tiesmaster/ultron-mirror" \
      org.opencontainers.image.description="git, ssh, jq, rsync, inotify-tools, httpd and gitleaks for the Home Assistant config mirror"
# busybox-extras for httpd, which serves the mirror's metrics file.
RUN apk add --no-cache bash git openssh-client jq rsync inotify-tools busybox-extras
COPY --from=gitleaks /usr/bin/gitleaks /usr/bin/gitleaks
CMD ["bash"]
