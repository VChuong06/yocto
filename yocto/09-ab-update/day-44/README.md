# Ngày 44 · Fault injection

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 45](../../09-ab-update/day-45/README.md)

## Mục tiêu

Có đường lỗi, boot ID khác nhau, root sau rollback và dữ liệu đúng.

## Kiến thức

Mỗi lượt chỉ thay một điều kiện và giữ baseline độc lập. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có đường lỗi, boot ID khác nhau, root sau rollback và dữ liệu đúng.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Chạy ma trận trong runbook, thu log từ /data của bản thử nghiệm và kiểm tra checksum.

Xem [runbook A/B](../runbook.md).

```sh
findmnt /data
cat /data/boot-*.log
sha256sum -c /data/baseline.sha256
```

**Kết quả mong đợi**  
Có đường lỗi, boot ID khác nhau, root sau rollback và dữ liệu đúng.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Thiếu log B thì có thể khẳng định đã rollback không?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
