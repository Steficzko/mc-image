# The static MinIO client, so backup Jobs never download it at run time.
# minio/mc was archived upstream in Nov 2025 (last release 2025-08-13, Go 1.24.6), so we build its final
# commit from source on current Go (1.26) with the CVE-flagged modules bumped (homelab SEC-56).
# busybox gives the init container `cp` + `sha256sum`; the Alpine-based dump containers run /tools/mc.
FROM golang:1.26-alpine AS build
ARG MC_COMMIT=77f82e18b5
ENV GOTOOLCHAIN=local CGO_ENABLED=0
RUN apk add --no-cache git
RUN git clone https://github.com/minio/mc /src && git -C /src checkout "$MC_COMMIT"
WORKDIR /src
RUN go get google.golang.org/grpc@latest golang.org/x/crypto@latest golang.org/x/net@latest github.com/klauspost/compress@latest \
 && go mod tidy
RUN go build -trimpath -tags kqueue -ldflags "$(go run buildscripts/gen-ldflags.go)" -o /mc . && /mc --version

FROM busybox:1.37.0
COPY --from=build /mc /mc
RUN chmod 0755 /mc
