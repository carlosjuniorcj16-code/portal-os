# Portal OS

A responsive browser-based Linux operations portal for SSH access and quick server maintenance.

## Stack
- Vanilla HTML/CSS/JS frontend: no framework or build step
- Debian 12 slim container with ttyd, Bash, OpenSSH client and essential diagnostics
- Docker Compose for self-hosted startup

## Run
    docker compose up --build -d
Open http://localhost:7681

The terminal starts inside the isolated container. Connect to remote hosts with:
    ssh user@your-server

## Security
Do not expose the terminal publicly without authentication and TLS. Compose binds to localhost. For remote use, put it behind an authenticated reverse proxy or VPN. Never bake credentials into the image. This is an unprivileged jump environment, not a host shell.

## Mobile/performance
No framework, responsive layout, native controls, reduced-motion support. Sidebar becomes compact navigation on narrow screens.