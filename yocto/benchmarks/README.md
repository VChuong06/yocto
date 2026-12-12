# Kết quả thực nghiệm

[Roadmap](../roadmap/README.md) · [A/B](../09-ab-update/runbook.md)

Mỗi lượt ghi một dòng. Giữ nguyên nguồn, thẻ, kernel, workload. Dùng cùng hai mốc thời gian và ghi riêng thời gian chờ build. Tính median sau ít nhất ba lần cùng điều kiện.

| Mục | Mốc đầu → cuối | Đơn vị | SHA / boot ID | Kết quả | Log |
|---|---|---|---|---|---|
| Boot Linux | Kernel → mẫu đầu | s | | | |
| RAM | Sau 60 s, 5 mẫu | KiB | | | |
| Rollback | Lệnh trial → mẫu đầu A | s | | | |
| Data | Trước → sau rollback | SHA-256 | | | |

Không điền số giả định vào bảng. Nếu phép đo thất bại, giữ cả lần đó trong mẫu số khi báo cáo tỉ lệ thành công.
