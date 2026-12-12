# Ngày 27 · Module đầu tiên

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 28](../../05-linux-kernel/day-28/README.md)

## Mục tiêu

Lưu tên package module và vị trí .ko theo pkgdata.

## Kiến thức

Module có mã init và exit. Kbuild chọn header theo kernel đích. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Lưu tên package module và vị trí .ko theo pkgdata.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc module pi-hello, build qua recipe và tìm package tạo ra.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake pi-hello
oe-pkgdata-util list-pkgs | grep pi-hello
```

**Kết quả mong đợi**  
Lưu tên package module và vị trí .ko theo pkgdata.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao một module nạp được vẫn có thể chưa quản lý device?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
