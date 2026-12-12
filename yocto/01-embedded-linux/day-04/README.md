# Ngày 04 · ELF và cross-compilation

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 05](../../01-embedded-linux/day-05/README.md)

## Mục tiêu

Ghi được x86-64 và AArch64 trên PC x86_64.

## Kiến thức

Compiler host tạo ELF cho host. Cross-compiler còn cần header và thư viện đúng ABI. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi được x86-64 và AArch64 trên PC x86_64.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Build hai binary khác tên và so Machine trong ELF header. Nếu thiếu, trên PC chạy sudo apt install gcc-aarch64-linux-gnu trước.

```bash
make -C applications
aarch64-linux-gnu-gcc -O2 applications/pi-health.c -o /tmp/pi-health-arm64
readelf -h applications/pi-health /tmp/pi-health-arm64 | grep Machine
```

**Kết quả mong đợi**  
Ghi được x86-64 và AArch64 trên PC x86_64.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Tại sao binary AArch64 có thể báo thiếu loader trên Pi?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
