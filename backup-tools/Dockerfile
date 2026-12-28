# Backup Job toolbox, replacing the nixery.dev images (BRAIN-62/STOR-51): nixery rebuilds on
# demand, so pinned digests stopped pulling on cold nodes. One image for all five Jobs:
# backup-catchup (bash kubectl jq coreutils), watchdog/replication/restore-test (mc curl jq),
# vaultwarden (sqlite mc tar gzip grep). Same mc binary as ghcr.io/steficzko/mc.
FROM registry.k8s.io/kubectl:v1.36.8@sha256:77966e0fd3e051675279e947dd669df39ed9875f46ca4a0320a99e0d20c5f7e3 AS kubectl
FROM ghcr.io/steficzko/mc:src-77f82e18b5-20261228@sha256:46470544078082ea3f175ed236b24a91c66f7ee6b0f7ce10b1b6e78a36ed558e AS mc

FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
RUN apk add --no-cache bash coreutils curl jq sqlite tar gzip grep findutils ca-certificates tzdata
COPY --from=kubectl /bin/kubectl /usr/local/bin/kubectl
COPY --from=mc /mc /usr/local/bin/mc
