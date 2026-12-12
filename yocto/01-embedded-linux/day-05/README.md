# Ngày 05 · Service và journal

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 06](../../02-yocto-fundamentals/day-06/README.md)

## Mục tiêu

Xác định ba mẫu và trạng thái kết thúc trong journal.

## Kiến thức

systemd thu stdout và quản lý vòng đời ứng dụng. Transient unit phù hợp để thử lệnh. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Xác định ba mẫu và trạng thái kết thúc trong journal.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Chạy ba mẫu bằng transient unit trên PC systemd. Phần tự bật lúc boot kiểm chứng ở ngày 15.

```bash
make -C applications
unit="lab-$(date +%s)"
sudo systemd-run --unit="$unit" --wait "$PWD/applications/pi-health" 1 3
sudo journalctl -u "$unit" -n 10 --no-pager
```

**Kết quả mong đợi**  
Xác định ba mẫu và trạng thái kết thúc trong journal.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Khác nhau giữa start và enable?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
