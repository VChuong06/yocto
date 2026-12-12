# Ngày 11 · Layer discovery

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 12](../../02-yocto-fundamentals/day-12/README.md)

## Mục tiêu

Provider trỏ tới meta-custom.

## Kiến thức

BBLAYERS chọn layer. BBFILES khai báo đường dẫn recipe được xét. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Provider trỏ tới meta-custom.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc meta-custom/conf/layer.conf và kiểm tra provider của app.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-layers
bitbake-layers show-recipes pi-health
```

**Kết quả mong đợi**  
Provider trỏ tới meta-custom.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Layer priority ảnh hưởng trường hợp nào?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
