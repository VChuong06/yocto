# Ngày 09 · BitBake task

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 10](../../02-yocto-fundamentals/day-10/README.md)

## Mục tiêu

Chỉ ra ba task và đường dẫn log nếu task chạy.

## Kiến thức

do_compile tạo binary, do_install đặt file vào staging, do_package tách package. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Chỉ ra ba task và đường dẫn log nếu task chạy.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Xem task của BusyBox và yêu cầu BitBake chạy đến compile.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -c listtasks busybox
bitbake -c compile busybox
```

**Kết quả mong đợi**  
Chỉ ra ba task và đường dẫn log nếu task chạy.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao yêu cầu compile có thể kết thúc rất nhanh?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
