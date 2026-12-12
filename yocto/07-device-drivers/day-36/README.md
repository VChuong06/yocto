# Ngày 36 · Tích hợp toàn bộ đường đọc

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 37](../../08-debugging/day-37/README.md)

## Mục tiêu

Có bằng chứng từ DT, binding và application trong cùng boot.

## Kiến thức

Ứng dụng chỉ phụ thuộc vào ABI /dev/pi_lab. Driver chịu trách nhiệm tạo device sau probe. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có bằng chứng từ DT, binding và application trong cùng boot.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Reboot, xác minh node vẫn tồn tại rồi chạy binary trong image.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
modprobe pi-lab
/usr/bin/read-device /dev/pi_lab
dmesg | grep pi-lab
```

**Kết quả mong đợi**  
Có bằng chứng từ DT, binding và application trong cùng boot.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- App nên làm gì nếu driver khởi động muộn?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
