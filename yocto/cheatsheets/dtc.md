# dtc

PC · root repo

```bash
dtc -@ -I dts -O dtb -o /tmp/lab.dtbo device-tree-overlays/pi-lab.dts
dtc -I dtb -O dts /tmp/lab.dtbo
```

Kiểm tra target-path và compatible.
