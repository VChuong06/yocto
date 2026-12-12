# Ngày 22 · Rootfs và dữ liệu bền vững

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 23](../../04-bootloader/day-23/README.md)

## Mục tiêu

Lập bảng mountpoint, source và kỳ vọng sau reboot.

## Kiến thức

tmpfs mất nội dung khi reboot. Một mount riêng có thể tồn tại qua thay đổi rootfs. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Lập bảng mountpoint, source và kỳ vọng sau reboot.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Đối chiếu fstab với mount thật và xác định nơi dữ liệu của app sẽ nằm.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
cat /etc/fstab
findmnt -T /var
findmnt -T /run
findmnt -T /
```

**Kết quả mong đợi**  
Lập bảng mountpoint, source và kỳ vọng sau reboot.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Dùng /var có luôn giữ được dữ liệu qua đổi slot không?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
