FROM ghcr.io/oxybot/base:latest

ARG USERNAME=vscode

# Install pnpm
RUN wget -qO- https://get.pnpm.io | env ENV="$HOME/.bashrc" SHELL="$(which bash)" bash -

# Finalize the image
ENV OXYBOT_CONTENT="node, playwright"
