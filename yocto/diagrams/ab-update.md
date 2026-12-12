# A/B update flow

```mermaid
flowchart TD
    A[Chạy A] --> B[Cài rootfs B]
    B --> C[Trial boot B]
    C --> D{Mẫu mới hợp lệ?}
    D -->|Có| E[Commit B nếu đã triển khai]
    D -->|Lỗi dịch vụ| F[Ghi log vào data]
    F --> G[Reboot thường]
    G --> H[Trở về A]
    H --> I[Kiểm tra hash]
```
