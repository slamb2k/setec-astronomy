ARG SHIPYARDD_BASE
FROM ${SHIPYARDD_BASE}

# The repo has no manifests or lockfiles, so there are no dependencies to install.
# It is shell only: the checks are `zsh -n`, `bash -n` and `shellcheck`.
USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends zsh shellcheck \
    && rm -rf /var/lib/apt/lists/*
