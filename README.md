# Architecture

Every file in this repository is a part of the architecture of the project.

- /srv (this project)
  - /www
    - /traefik
      - /config (traefik.yml and dynamic.yml)
      - /traefik-certificates (letsencrypt certificates)
      - docker-compose.yml
  - minecraft (for all my minecraft servers)
  - watchtower (for automatic docker image update)
- /opt
