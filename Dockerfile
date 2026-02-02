# Minimal example image for GHCR publishing.
# Replace this with your real app build.

FROM alpine:3.19

# Set this at build time (the workflow does this automatically).
# Example: docker build --build-arg SOURCE_REPO=https://github.com/OWNER/REPO .
ARG SOURCE_REPO
LABEL org.opencontainers.image.source=$SOURCE_REPO

RUN adduser -D -u 10001 appuser
USER appuser

CMD ["sh", "-c", "echo 'Hello from GHCR image for '""$HOSTNAME"""; sleep 3600"]
