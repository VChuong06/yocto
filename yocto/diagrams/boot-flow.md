# Boot flow

```mermaid
flowchart TD
    A[Boot ROM] --> B[EEPROM bootloader]
    B --> C[FAT và config.txt]
    C --> D[Kernel và DTB]
    C --> E[cmdline.txt]
    E --> F[Mount root]
    D --> F
    F --> G[systemd PID 1]
    G --> H[pi-health]
```
