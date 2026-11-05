# Ansible playbook for syrup-video

## Update docker compose on syrup-video

```bash
just play site.yml --host=rpi-top --tag=syrup-video
```

```bash
mosquitto_sub -h heia-ms-pi-ctrl.crayfish-velociraptor.ts.net -t "heiafr/ms/bike/#" -v | ts "%.s"
```

