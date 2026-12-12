# Ngày 32 · Driver binding

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 33](../../07-device-drivers/day-33/README.md)

## Mục tiêu

Ghi cặp device và driver thật trên board.

## Kiến thức

Bus ghép device với driver theo match table. Symlink driver là bằng chứng binding. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi cặp device và driver thật trên board.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Tìm một platform device đang bind và đọc tên driver.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
for d in /sys/bus/platform/devices/*; do if [ -L "$d/driver" ]; then echo "$d"; readlink -f "$d/driver"; break; fi; done
```

**Kết quả mong đợi**  
Ghi cặp device và driver thật trên board.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Khi nào module có mặt trong lsmod nhưng thiếu symlink driver?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
