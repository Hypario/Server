# Issues

if you have issues when restarting the docker compose (VPN is not connecting again)

- start a fresh setup (remove all config folder and data)
- start the docker compose
- connect to the UI interface
- UI > Global Settings > Wireguard Config File Path and set it to `/etc/wireguard/wg_confs/wg0.conf`
