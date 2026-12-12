# Ngày 14 · Class và include

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 15](../../03-advanced-yocto/day-15/README.md)

## Mục tiêu

Nối được biến service trong recipe với unit trong package.

## Kiến thức

inherit dùng lại logic class. require cung cấp metadata chung và báo lỗi khi thiếu file. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Nối được biến service trong recipe với unit trong package.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc class systemd trong Poky và tra hàm xử lý service. Tách SUMMARY của app vào file .inc rồi require lại khi thực hành mở rộng.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
find ../poky/meta -name systemd.bbclass
bitbake -e pi-health | grep '^SYSTEMD_' | head -20
```

**Kết quả mong đợi**  
Nối được biến service trong recipe với unit trong package.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Khi nào dùng class thay cho include?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
