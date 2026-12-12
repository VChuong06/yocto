# Driver architecture

```mermaid
flowchart TD
    A[Device Tree node] --> B[Platform device]
    C[Module pi-lab] --> D[Platform driver]
    B --> E{Match compatible}
    D --> E
    E -->|Có| F[probe]
    F --> G[miscdevice]
    G --> H["/dev/pi_lab"]
    I[read-device] --> H
    E -->|Chưa| J[Kiểm tra modalias]
```
