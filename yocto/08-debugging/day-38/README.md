# Ngày 38 · Debug probe

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 39](../../08-debugging/day-39/README.md)

## Mục tiêu

Ghi kết quả hoặc tra device path thực trong symlink nếu kernel đặt tên khác.

## Kiến thức

Log kernel và symlink sysfs trả lời hai câu hỏi khác nhau về việc nạp module và binding. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi kết quả hoặc tra device path thực trong symlink nếu kernel đặt tên khác.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

So log pi-hello với pi-lab, kiểm tra modalias của device ảo.

```sh
dmesg | grep -E 'pi-hello|pi-lab'
ls -l /sys/bus/platform/drivers/pi-lab
cat /sys/bus/platform/devices/pi-lab/modalias
```

**Kết quả mong đợi**  
Ghi kết quả hoặc tra device path thực trong symlink nếu kernel đặt tên khác.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Cách phân biệt lỗi match với lỗi trả về từ probe?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
