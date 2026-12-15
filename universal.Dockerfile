FROM ghcr.io/oxybot/base:latest

ARG USERNAME=vscode

USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        python3 \
    && rm -rf /var/lib/apt/lists/*

# Install .Net sdk
USER root
RUN curl -L https://dot.net/v1/dotnet-install.sh -o /tmp/dotnet-install.sh
RUN chmod +x /tmp/dotnet-install.sh
RUN DOTNET_INSTALL_DIR=/usr/share/dotnet /tmp/dotnet-install.sh --channel STS --version latest
ENV DOTNET_ROOT=/usr/share/dotnet
ENV PATH=$PATH:$DOTNET_ROOT:$DOTNET_ROOT/tools
RUN printf '%s\n' \
    'export DOTNET_ROOT=/usr/share/dotnet' \
    'export PATH="$PATH:$DOTNET_ROOT:$DOTNET_ROOT/tools"' \
    > /etc/profile.d/dotnet.sh \
    && chmod 0644 /etc/profile.d/dotnet.sh

# Ensure latest pnpm are installed
USER ${USERNAME}
RUN wget -qO- https://get.pnpm.io | env ENV="$HOME/.bashrc" SHELL="$(which bash)" bash -

# Finalize the image
WORKDIR /home/${USERNAME}
ENV OXYBOT_CONTENT="node, python, .net"
