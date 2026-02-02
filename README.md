# ghrc-permission-linking

Build and push a Docker image to GitHub Container Registry (GHCR).

## Push Docker image to GHCR

This repo includes a ready-to-use workflow that builds and pushes a Docker image to GitHub Container Registry (GHCR):
- `.github/workflows/ghcr-docker-publish.yml`

### Requirements

- The workflow uses `secrets.GITHUB_TOKEN` (built-in) and requests `packages: write`.
- The first time you publish, you may need to set the package visibility in GitHub UI (public/private) depending on your needs.

### Auto-inherit repo permissions

For GHCR (container registry), a package can inherit access permissions from a linked repository.

This repo sets the image label in the Dockerfile:

`org.opencontainers.image.source=https://github.com/<owner>/<repo>`

That links the package to this repository *at publish time*, which is the key requirement for GitHub to automatically inherit repo permissions.

If your organization has disabled “Inherit access from source repository” by default, you’ll need to re-enable it in:
- Org Settings → Packages → Default Package Settings, or
- The package’s settings page (“Inherit access from repository”).

### Image name and tags

Images are published to:

`ghcr.io/<owner>/<repo>`

Tags include:
- `sha-<gitsha>`
- `<branch>`
- `<tag>` (for tag pushes like `v1.2.3`)
- `latest` (only on default branch)

### How to run

- Push to `main` (or create a `v*` tag) and the workflow will build+push.
- Or run it manually via **Actions → Build & Push to GHCR** (supports a `push=false` build-only run).

### Local push (optional)

```bash
export GHCR_OWNER=OWNER
export IMAGE=ghcr.io/$GHCR_OWNER/REPO:dev

docker build --build-arg SOURCE_REPO=https://github.com/$GHCR_OWNER/REPO -t "$IMAGE" .
echo "YOUR_GH_PAT" | docker login ghcr.io -u "YOUR_GH_USERNAME" --password-stdin
docker push "$IMAGE"
```