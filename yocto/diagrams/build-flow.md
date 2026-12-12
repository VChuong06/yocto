# Build flow

```mermaid
flowchart TD
    A[Layers và local.conf] --> B[BitBake parse]
    B --> C{Có sstate phù hợp?}
    C -->|Có| D[Khôi phục task]
    C -->|Thiếu| E[Fetch và compile]
    E --> F[Install và package]
    D --> G[Root filesystem]
    F --> G
    G --> H[Wic image]
```
