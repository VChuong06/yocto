# Ngày 20 · Kernel command line

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 21](../../04-bootloader/day-21/README.md)

## Mục tiêu

Xác định root, kiểu filesystem và console nếu có.

## Kiến thức

Firmware nạp cấu hình từ FAT. Kernel diễn giải root= và console=. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Xác định root, kiểu filesystem và console nếu có.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Tách tham số trên từng dòng rồi so root= với mount thật.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
tr ' ' '\n' </proc/cmdline
findmnt -no SOURCE,FSTYPE /
```

**Kết quả mong đợi**  
Xác định root, kiểu filesystem và console nếu có.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Nếu root= dùng PARTUUID, cần tra thông tin gì?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
