ARG SHIPYARDD_BASE
FROM ${SHIPYARDD_BASE}

# The repo has no manifests or lockfiles, so there are no dependencies to install.
# It is shell only: `make check` runs `bash -n`, `zsh -n`, `shellcheck` and `shfmt -d`.
USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends make zsh shellcheck shfmt \
    && rm -rf /var/lib/apt/lists/*
