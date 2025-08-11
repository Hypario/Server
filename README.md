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

# Troubleshooting

## Traefik

### traefik not renewing certificates
If Traefik is not renewing certificates, check the following:

1. Ensure that traefik has access to the internet.
```bash
docker exec -it traefik ping google.com
```
if it does not work, check if it's a DNS issue or a network issue.
```bash
docker exec -it traefik ping 8.8.8.8
```

2. Ensure that you have internet access.
```bash
ping google.com
```
if it does work, check if your firewall is blocking Docker or your internet connection.
In my case, this project is running on a dedicated server, accessible via SSH
so it wasn't an internet issue.

I restarted the firewall and the docker service 
after making sure that docker and my internet wasn't blocked.
```bash
sudo systemctl restart docker
sudo firewall-cmd --reload
```
