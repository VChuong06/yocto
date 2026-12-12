# Ngày 16 · Distro policy

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 17](../../03-advanced-yocto/day-17/README.md)

## Mục tiêu

Ghi một policy, một thuộc tính phần cứng và lý do tách chúng.

## Kiến thức

Distro quyết định policy chung, machine mô tả board. Tách policy để tái sử dụng cho image khác. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi một policy, một thuộc tính phần cứng và lý do tách chúng.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc cấu hình poky và tìm nơi khai báo INIT_MANAGER. Phác thảo một .conf có require conf/distro/poky.conf.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -e bsp-lab-image | grep -E '^(DISTRO|DISTRO_FEATURES|INIT_MANAGER|MACHINE)='
```

**Kết quả mong đợi**  
Ghi một policy, một thuộc tính phần cứng và lý do tách chúng.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Thay init system có thể làm những recipe nào build lại?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
