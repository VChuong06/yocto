# Ngày 42 · Update vào slot rảnh

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 43](../../09-ab-update/day-43/README.md)

## Mục tiêu

Mô phỏng giữ B, lab thật ghi được artifact đúng slot khi đủ điều kiện.

## Kiến thức

Cài B khi A đang chạy để giữ đường boot mặc định. Kiểm tra hash trước khi ghi. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Mô phỏng giữ B, lab thật ghi được artifact đúng slot khi đủ điều kiện.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Thực hiện mục chuẩn bị trong runbook, thử script mô phỏng trên PC trước.

Xem [runbook A/B](../runbook.md).

```bash
bash scripts/simulate-ab.sh pass
```

**Kết quả mong đợi**  
Mô phỏng giữ B, lab thật ghi được artifact đúng slot khi đủ điều kiện.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Checksum khác chữ ký của nhà phát hành ở đâu?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
