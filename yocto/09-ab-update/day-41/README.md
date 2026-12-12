# Ngày 41 · Thiết kế slot

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 42](../../09-ab-update/day-42/README.md)

## Mục tiêu

Có sơ đồ p1 đến p4, điều kiện rollback và kế hoạch phục hồi bằng thẻ tốt.

## Kiến thức

Root A, Root B cần tách riêng. Data lưu ngoài hai root và firmware có thể dùng chung ở lab. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có sơ đồ p1 đến p4, điều kiện rollback và kế hoạch phục hồi bằng thẻ tốt.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Đọc runbook A/B, vẽ layout và kiểm tra thiết bị hiện tại trước khi tạo image thử nghiệm.

Xem [runbook A/B](../runbook.md).

```sh
findmnt /
cat /proc/partitions
cat /proc/cmdline
```

**Kết quả mong đợi**  
Có sơ đồ p1 đến p4, điều kiện rollback và kế hoạch phục hồi bằng thẻ tốt.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Điều gì xảy ra nếu B cần một kernel ABI mới?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
