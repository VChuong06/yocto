# Ngày 19 · Boot ROM và EEPROM

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 20](../../04-bootloader/day-20/README.md)

## Mục tiêu

Tách được bằng chứng trước kernel và sau khi kernel chạy.

## Kiến thức

Firmware chọn boot media trước khi kernel tạo log. dmesg bắt đầu khi kernel đã chạy. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Tách được bằng chứng trước kernel và sau khi kernel chạy.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Ghi thông tin bootloader có trong Device Tree và mốc kernel sớm nhất còn giữ.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
ls /proc/device-tree/chosen
dmesg | head -15
```

**Kết quả mong đợi**  
Tách được bằng chứng trước kernel và sau khi kernel chạy.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Mất nguồn ở tầng firmware có để lại journal không?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
