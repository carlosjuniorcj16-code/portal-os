FROM debian:bookworm-slim AS ttyd-build
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends build-essential cmake git libjson-c-dev libwebsockets-dev && rm -rf /var/lib/apt/lists/*
RUN git clone --depth 1 https://github.com/tsl0922/ttyd.git /src/ttyd && cmake -S /src/ttyd -B /src/ttyd/build && cmake --build /src/ttyd/build --parallel 2 && cmake --install /src/ttyd/build

FROM debian:bookworm-slim
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends bash ca-certificates curl openssh-client procps iproute2 dnsutils less nano vim-tiny git htop tmux python3 coreutils util-linux libwebsockets17 libjson-c5 && rm -rf /var/lib/apt/lists/*
COPY --from=ttyd-build /usr/local/bin/ttyd /usr/local/bin/ttyd
RUN useradd --create-home --shell /bin/bash portal && mkdir -p /workspace && chown -R portal:portal /workspace /home/portal
WORKDIR /workspace
USER portal
EXPOSE 7681
CMD ["ttyd","-p","7681","-W","-t","titleFixed=Portal OS Shell","-t","fontSize=14","bash","-l"]