# Ngày 31 · Tạo overlay

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 32](../../07-device-drivers/day-32/README.md)

## Mục tiêu

PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot.

## Kiến thức

Fragment nhắm vào node cha và bổ sung node con. Overlay mẫu tạo một platform device ảo. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Build DTBO, decompile rồi cài theo hướng dẫn overlay. Sau reboot đối chiếu compatible.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```bash
make -C device-tree-overlays
dtc -I dtb -O dts device-tree-overlays/pi-lab.dtbo | grep compatible
```

**Kết quả mong đợi**  
PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao build DTBO thành công chưa chứng minh firmware đã áp dụng nó?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/devicetree/overlay-notes.html) · [www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
