# Ngày 12 · Recipe ứng dụng

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 13](../../03-advanced-yocto/day-13/README.md)

## Mục tiêu

Tìm thấy /usr/bin/pi-health và service unit.

## Kiến thức

SRC_URI liên kết source với task. Biến D là staging root, bindir là đích trên target. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Tìm thấy /usr/bin/pi-health và service unit.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc recipe pi-health rồi đối chiếu từng lệnh install với pkgdata.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake pi-health
oe-pkgdata-util list-pkg-files pi-health
```

**Kết quả mong đợi**  
Tìm thấy /usr/bin/pi-health và service unit.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Điều gì xảy ra nếu Makefile ghi cứng gcc?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
