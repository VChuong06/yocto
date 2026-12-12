# Ngày 21 · U-Boot và Pi 5

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 22](../../04-bootloader/day-22/README.md)

## Mục tiêu

Ghi kết luận có nguồn hoặc trạng thái chưa xác nhận trên Pi 5.

## Kiến thức

Sự tồn tại của recipe khác với khả năng boot trên revision board cụ thể. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi kết luận có nguồn hoặc trạng thái chưa xác nhận trên Pi 5.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Làm checklist xác minh U-Boot trong hướng dẫn build. Ghi provider, version, machine override và bằng chứng hỗ trợ.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-recipes 'u-boot*'
git -C ../meta-raspberrypi grep -in 'u-boot' -- conf/machine | head -25
```

**Kết quả mong đợi**  
Ghi kết luận có nguồn hoặc trạng thái chưa xác nhận trên Pi 5.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Defconfig nào thực sự được revision đang dùng hỗ trợ?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
