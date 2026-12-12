# Ngày 10 · Biến và override

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 11](../../02-yocto-fundamentals/day-11/README.md)

## Mục tiêu

Ghi MACHINE, distro và một package có trong danh sách.

## Kiến thức

Giá trị cuối phụ thuộc assignment, override và thứ tự mở rộng biến. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi MACHINE, distro và một package có trong danh sách.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc giá trị đã expand và truy nguồn một phép gán trong bitbake -e.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -e core-image-minimal | grep -E '^(MACHINE|OVERRIDES|IMAGE_INSTALL|DISTRO)='
```

**Kết quả mong đợi**  
Ghi MACHINE, distro và một package có trong danh sách.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao :append thường cần khoảng trắng đầu chuỗi?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
