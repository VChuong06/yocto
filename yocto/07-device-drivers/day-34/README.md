# Ngày 34 · Platform driver

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 35](../../07-device-drivers/day-35/README.md)

## Mục tiêu

Có device đã bind và dòng pi-lab ready.

## Kiến thức

of_match_table phải khớp compatible. probe đăng ký miscdevice khi node được nhận. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có device đã bind và dòng pi-lab ready.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Dùng driver image và overlay ngày 31. Nạp module và đọc device.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
modprobe pi-lab
ls -l /dev/pi_lab
cat /dev/pi_lab
ls -l /sys/bus/platform/drivers/pi-lab
```

**Kết quả mong đợi**  
Có device đã bind và dòng pi-lab ready.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Thiếu node hay lỗi probe, kiểm tra theo thứ tự nào?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
