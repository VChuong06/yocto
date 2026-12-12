# Ngày 17 · SDK và devtool

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 18](../../03-advanced-yocto/day-18/README.md)

## Mục tiêu

Lưu task và đường dẫn deploy dự kiến. Nếu đủ chỗ chạy bitbake -c populate_sdk bsp-lab-image.

## Kiến thức

SDK cung cấp sysroot và toolchain tương ứng với image. devtool tạo workspace sửa source. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Lưu task và đường dẫn deploy dự kiến. Nếu đủ chỗ chạy bitbake -c populate_sdk bsp-lab-image.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Kiểm tra dung lượng, liệt kê task SDK và đọc help trước khi quyết định build SDK.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
df -h .
devtool status
bitbake -c listtasks bsp-lab-image | grep populate_sdk
```

**Kết quả mong đợi**  
Lưu task và đường dẫn deploy dự kiến. Nếu đủ chỗ chạy bitbake -c populate_sdk bsp-lab-image.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao sysroot cần đi cùng compiler?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
