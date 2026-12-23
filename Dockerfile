FROM debian:bookworm-slim
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends ttyd bash ca-certificates curl openssh-client procps iproute2 dnsutils less nano vim-tiny git htop tmux python3 coreutils util-linux && rm -rf /var/lib/apt/lists/*
RUN useradd --create-home --shell /bin/bash portal && mkdir -p /workspace && chown -R portal:portal /workspace /home/portal
WORKDIR /workspace
USER portal
EXPOSE 7681
CMD ["ttyd","-p","7681","-W","-t","titleFixed=Portal OS Shell","-t","fontSize=14","bash","-l"]