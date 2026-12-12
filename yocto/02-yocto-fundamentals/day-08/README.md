# Ngày 08 · Deploy và boot

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 09](../../02-yocto-fundamentals/day-09/README.md)

## Mục tiêu

aarch64 và xác định được source của root filesystem.

## Kiến thức

File Wic chứa phân vùng. File kernel riêng chưa đủ để ghi toàn bộ thẻ. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] aarch64 và xác định được source của root filesystem.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Làm mục Ghi thẻ trong hướng dẫn build. Đăng nhập console Pi rồi đối chiếu ngày 01.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
uname -m
findmnt /
cat /etc/os-release
```

**Kết quả mong đợi**  
aarch64 và xác định được source của root filesystem.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Phân vùng boot khác phân vùng root ở đâu?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
