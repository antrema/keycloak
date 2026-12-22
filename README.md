# keycloak

Docker image of Keycloak with the Antrema certificates.

It is based on the official image `quay.io/keycloak/keycloak`. The build
options (PostgreSQL, `/auth` path, local cache) are fixed in the image.

## Release

Push a Git tag with the Keycloak version, for example `26.8.4`. GitHub Actions
builds the image and publishes it as `ghcr.io/antrema/keycloak:<tag>`.
