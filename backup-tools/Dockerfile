# Backup Job toolbox, replacing the nixery.dev images (BRAIN-62/STOR-51): nixery rebuilds on
# demand, so pinned digests stopped pulling on cold nodes. One image for all five Jobs:
# backup-catchup (bash kubectl jq coreutils), watchdog/replication/restore-test (mc curl jq),
# vaultwarden (sqlite mc tar gzip grep). Same mc binary as ghcr.io/steficzko/mc.
FROM registry.k8s.io/kubectl:v1.36.8@sha256:77966e0fd3e051675279e947dd669df39ed9875f46ca4a0320a99e0d20c5f7e3 AS kubectl
FROM ghcr.io/steficzko/mc:RELEASE.2025-08-13T08-35-41Z@sha256:fc471559bd4d9a058985680ce49771626405886eebabaee6b7d5d1265c8ef823 AS mc

FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
RUN apk add --no-cache bash coreutils curl jq sqlite tar gzip grep findutils ca-certificates tzdata
COPY --from=kubectl /bin/kubectl /usr/local/bin/kubectl
COPY --from=mc /mc /usr/local/bin/mc
