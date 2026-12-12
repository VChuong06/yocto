# Ngày 03 · System call và lỗi

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 04](../../01-embedded-linux/day-04/README.md)

## Mục tiêu

Có ba mẫu và mã lỗi 2 cho chu kỳ 0.

## Kiến thức

fopen và fscanf có thể thất bại ở các bước khác nhau. Tách stderr giúp giữ định dạng dữ liệu. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có ba mẫu và mã lỗi 2 cho chu kỳ 0.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Đọc ứng dụng mẫu, chạy chu kỳ một giây rồi ép lỗi đầu vào.

```bash
make -C applications
applications/pi-health 1 3
applications/pi-health 0 1 || echo "exit=$?"
```

**Kết quả mong đợi**  
Có ba mẫu và mã lỗi 2 cho chu kỳ 0.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao log cần fflush khi chạy dưới systemd?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
