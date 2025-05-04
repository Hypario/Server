# Architecture

Every file in this repository is a part of the architecture of the project.

- /srv (this project)
  - /www
    - /traefik
      - /config (traefik.yml and dynamic.yml)
      - /traefik-certificates (letsencrypt certificates)
      - docker-compose.yml
    - /drive
      - docker-compose.yml
      - /data (contains all the data of drive, not the database and is not versioned)
    - /portainer
      - docker-compose.yml
  - minecraft (for all my minecraft servers)
  - watchtower (for automatic docker image update)
  - /vpn
    - wireguard
      - docker-compose.yml
      - .env.example
- /var
  - /lib
    - /drive
      - filebrowser.db (the database of drive)
    - /portainer (portainer data) 

# needed

```bash
docker network create --driver bridge traefik
docker network create --driver bridge --subnet 10.10.10.0/24 wireguard
```
