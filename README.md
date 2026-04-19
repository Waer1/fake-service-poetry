Poetry variant of the GitHub App token POC.

Same flow as `Waer1/fake-service` (which uses `uv`): a GitHub App
installation token is minted in CI and passed to `docker build` as a
BuildKit secret. The Dockerfile uses that secret to rewrite
`github.com` URLs so `poetry install` can clone the private
`fake-sdk` dependency.
