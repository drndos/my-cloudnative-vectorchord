FROM ghcr.io/tensorchord/cloudnative-vectorchord:16.10-0.5.3

ARG CNPG_TAG=16
ARG PGVECTORS_TAG=v0.4.0
ARG TARGETARCH=amd64

# drop to root to install packages
USER root
ADD https://github.com/tensorchord/pgvecto.rs/releases/download/$PGVECTORS_TAG/vectors-pg${CNPG_TAG%.*}_${PGVECTORS_TAG#"v"}_$TARGETARCH.deb ./pgvectors.deb
RUN apt install ./pgvectors.deb

USER postgres