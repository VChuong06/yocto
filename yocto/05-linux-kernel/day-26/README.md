# Ngày 26 · Kconfig và Kbuild

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 27](../../05-linux-kernel/day-27/README.md)

## Mục tiêu

Giải thích y, m, unset và xác nhận hỗ trợ modules của target.

## Kiến thức

Kconfig xác định lựa chọn. Kbuild dùng lựa chọn để compile built-in hoặc module. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Giải thích y, m, unset và xác nhận hỗ trợ modules của target.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm CONFIG_MODULES trong cấu hình đã sinh. Với menuconfig hãy thoát không lưu khi chỉ khảo sát.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -c configure virtual/kernel
dir=$(bitbake -e virtual/kernel | sed -n 's/^B="\(.*\)"$/\1/p')
grep '^CONFIG_MODULES=' "$dir/.config"
```

**Kết quả mong đợi**  
Giải thích y, m, unset và xác nhận hỗ trợ modules của target.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Chỉnh trực tiếp .config có tồn tại khi clean build không?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
