# A/B Update · ngày 41–45

[Trang chủ](../README.md) · [Từ khóa](../keywords/09-ab-update.md) · [Runbook A/B](runbook.md)

## Mục tiêu

Kiểm chứng rollback khi Linux đã boot nhưng sampler lỗi.

```mermaid
flowchart TD
    n0["A ổn định"] --> n1["Thử B"] --> n2["Kiểm tra mẫu"] --> n3["Quyết định"]
```

## Kiến thức

- [ ] slot A và B
- [ ] tryboot
- [ ] health check
- [ ] persistent data
- [ ] rollback
- [ ] signed bundle

## Bài thực hành

- [41 · Thiết kế slot](day-41/README.md) — Đọc runbook A/B, vẽ layout và kiểm tra thiết bị hiện tại trước khi tạo image thử nghiệm.
- [42 · Update vào slot rảnh](day-42/README.md) — Thực hiện mục chuẩn bị trong runbook, thử script mô phỏng trên PC trước.
- [43 · Kiểm tra ứng dụng và rollback](day-43/README.md) — Thực hiện nhánh lỗi trong runbook. So sánh trace mô phỏng dưới đây với log board.
- [44 · Fault injection](day-44/README.md) — Chạy ma trận trong runbook, thu log từ /data của bản thử nghiệm và kiểm tra checksum.
- [45 · Đóng gói portfolio](day-45/README.md) — Chạy link checker, xem lịch sử, cập nhật benchmark và viết giới hạn demo.

## Sản phẩm

Hai boot ID, log lỗi B, log A phục hồi, checksum và thời gian đo.

## Definition of Done

- [ ] README liên kết log thật, bảng đo có đơn vị và ghi rõ các thử nghiệm còn thiếu.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html)
