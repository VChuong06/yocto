# Ngày 07 · Build đầu tiên

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 08](../../02-yocto-fundamentals/day-08/README.md)

## Mục tiêu

Task Summary kết thúc thành công hoặc ghi rõ task lỗi và đánh dấu đang học.

## Kiến thức

BitBake lập graph dependency, scheduler phân phối task rồi dùng sstate nếu signature phù hợp. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Task Summary kết thúc thành công hoặc ghi rõ task lỗi và đánh dấu đang học.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Hoàn tất cấu hình theo hướng dẫn build, chạy lệnh và quan sát terminal khác. Nếu build kéo dài, ghi task cuối.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-layers
bitbake core-image-minimal
```

**Kết quả mong đợi**  
Task Summary kết thúc thành công hoặc ghi rõ task lỗi và đánh dấu đang học.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- BB_NUMBER_THREADS và PARALLEL_MAKE giới hạn hai thứ gì?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
