# systemd

Pi · image có app

```bash
systemctl status pi-health --no-pager
systemctl cat pi-health
journalctl -b -u pi-health -n 20 --no-pager
systemctl --failed
```

Đối chiếu ExecStart, exit code và boot hiện tại.
