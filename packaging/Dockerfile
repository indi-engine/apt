FROM debian:bookworm AS build

ARG VERSION

ENV DEBIAN_FRONTEND=noninteractive

WORKDIR /app

RUN apt-get update \
    && apt-get install --yes --no-install-recommends \
        gcc libc6-dev shc dpkg \
    && rm -rf /var/lib/apt/lists/*

COPY indi ./indi
COPY packaging/build.sh ./packaging/build.sh

RUN bash packaging/build.sh "$VERSION"

FROM scratch

ARG VERSION

COPY --from=build /app/build/indi_${VERSION}_all.deb /
