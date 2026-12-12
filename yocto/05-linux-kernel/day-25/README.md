# Ngày 25 · Source tree

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 26](../../05-linux-kernel/day-26/README.md)

## Mục tiêu

Tìm được drivers, arch/arm64, include và revision nguồn kernel.

## Kiến thức

Thư mục S của kernel recipe có thể khác thư mục B chứa .config và object. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Tìm được drivers, arch/arm64, include và revision nguồn kernel.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm đường dẫn source và build thực tế. Chạy patch trước khi đọc tree.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -c patch virtual/kernel
bitbake -e virtual/kernel | grep -E '^(S|B|PN|PV|SRCREV)='
```

**Kết quả mong đợi**  
Tìm được drivers, arch/arm64, include và revision nguồn kernel.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao không lấy source từ một kernel bất kỳ để build module?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
