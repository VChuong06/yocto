# Ngày 18 · Wic và partition

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 19](../../04-bootloader/day-19/README.md)

## Mục tiêu

Vẽ đúng thứ tự phân vùng và ghi loại filesystem.

## Kiến thức

WKS mô tả cách kết hợp boot files, rootfs và partition table. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Vẽ đúng thứ tự phân vùng và ghi loại filesystem.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm file WKS đang được chọn rồi đối chiếu từng part với thẻ đã boot.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -e bsp-lab-image | grep -E '^(WKS_FILE|WKS_FULL_PATH|IMAGE_FSTYPES)='
find ../meta-raspberrypi -name '*.wks*'
```

**Kết quả mong đợi**  
Vẽ đúng thứ tự phân vùng và ghi loại filesystem.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Nếu thay root partition, chỗ nào còn tham chiếu root cũ?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
