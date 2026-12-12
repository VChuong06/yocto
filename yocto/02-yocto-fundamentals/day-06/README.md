# Ngày 06 · Chọn BSP và chuẩn bị host

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 07](../../02-yocto-fundamentals/day-07/README.md)

## Mục tiêu

Có hai SHA và file raspberrypi5.conf. Đã kiểm tra giới hạn RAM.

## Kiến thức

MACHINE chọn metadata board. Branch tương thích giúp tránh lỗi khi parse. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có hai SHA và file raspberrypi5.conf. Đã kiểm tra giới hạn RAM.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Làm mục Chuẩn bị trong hướng dẫn build. Lưu SHA và kiểm tra RAM, swap, disk.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
free -h
swapon --show
df -h "$HOME"
git -C ~/pi5-work/poky rev-parse HEAD
git -C ~/pi5-work/meta-raspberrypi rev-parse HEAD
```

**Kết quả mong đợi**  
Có hai SHA và file raspberrypi5.conf. Đã kiểm tra giới hạn RAM.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Một branch có cố định được source theo thời gian không?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
