FROM ghcr.io/kirodotdev/kirocrew:stable

USER root

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    git \
    curl \
    jq \
    unzip \
    zip \
    && curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg \
        | dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg \
    && chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" \
        > /etc/apt/sources.list.d/github-cli.list \
    && apt-get update && apt-get install -y gh \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Permissions & Environment Considerations:
# - Home Directory Persistence: The kirocrew user's home directory is mounted as
#   a named volume (kirocrew-home) in docker-compose.yaml, so gh auth login
#   credentials and global git config persist across container restarts.
# - PATH Verification: All installed binaries land in /usr/bin, which is on the
#   default system PATH — no explicit paths needed for the kirocrew user.

USER kirocrew
