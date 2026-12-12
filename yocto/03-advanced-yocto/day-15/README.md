# Ngày 15 · Image riêng

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 16](../../03-advanced-yocto/day-16/README.md)

## Mục tiêu

PID 1 là systemd, service enabled, có mẫu sau boot.

## Kiến thức

IMAGE_INSTALL đưa package vào rootfs. Enable unit tạo liên kết để dịch vụ được khởi động. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] PID 1 là systemd, service enabled, có mẫu sau boot.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Build bsp-lab-image trên PC rồi ghi thẻ theo hướng dẫn. Kiểm tra first boot trực tiếp trên Pi.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
cat /proc/1/comm
systemctl is-enabled pi-health
journalctl -b -u pi-health -n 8 --no-pager
```

**Kết quả mong đợi**  
PID 1 là systemd, service enabled, có mẫu sau boot.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Cách phân biệt thiếu package và thiếu enable?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
