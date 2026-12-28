# mc-image

`ghcr.io/steficzko/mc:src-<commit>-<date>` — busybox + the static MinIO client at `/mc`, built from source (upstream archived Nov 2025).
Used as the `copy-mc` init container of the homelab backup CronJobs (`cp /mc /tools/mc`).
Rebuild: Actions → build → Run workflow. The summary prints the image pin and the /mc sha256 the CronJobs check.
