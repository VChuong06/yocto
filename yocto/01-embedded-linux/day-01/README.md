# Ngày 01 · Kiểm kê hệ thống

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 02](../../01-embedded-linux/day-02/README.md)

## Mục tiêu

Lưu được ba thông tin và dự đoán aarch64 trên Pi.

## Kiến thức

uname cho biết kernel đang chạy, còn os-release mô tả user space. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Lưu được ba thông tin và dự đoán aarch64 trên Pi.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Ghi lại CPU architecture, kernel và distro. Dự đoán kết quả trên Pi.

```bash
uname -m
uname -r
cat /etc/os-release
```

**Kết quả mong đợi**  
Lưu được ba thông tin và dự đoán aarch64 trên Pi.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao hai máy chạy cùng distro có thể cần hai binary?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
