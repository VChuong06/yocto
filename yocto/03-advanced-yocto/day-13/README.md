# Ngày 13 · Append và patch

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 14](../../03-advanced-yocto/day-14/README.md)

## Mục tiêu

Lưu một cặp recipe và append thực tế, nêu cách nhận ra append không khớp.

## Kiến thức

bbappend bổ sung metadata cho recipe cùng tên. Patch thay đổi source sau unpack. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Lưu một cặp recipe và append thực tế, nêu cách nhận ra append không khớp.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm một append do BSP cung cấp. Xem recipe đích. Thử thêm EXTRA_OEMAKE vào append của app sau khi ghi baseline.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-appends | head -40
bitbake -e pi-health | grep '^SRC_URI='
```

**Kết quả mong đợi**  
Lưu một cặp recipe và append thực tế, nêu cách nhận ra append không khớp.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Khi nào cần patch source thay vì sửa biến?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
