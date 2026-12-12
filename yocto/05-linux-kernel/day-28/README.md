# Ngày 28 · Kernel memory và context

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 29](../../05-linux-kernel/day-29/README.md)

## Mục tiêu

Vẽ luồng copy dữ liệu và ghi một trường hợp không được sleep.

## Kiến thức

User pointer phải được truy cập bằng API an toàn. Một thao tác có thể sleep cần đúng context. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Vẽ luồng copy dữ liệu và ghi một trường hợp không được sleep.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Đọc driver mẫu. Theo luồng read từ user space tới simple_read_from_buffer và tìm cách quản lý lifetime.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
grep -nE 'read|probe|misc|devm_' kernel-modules/pi-lab/pi-lab.c
```

**Kết quả mong đợi**  
Vẽ luồng copy dữ liệu và ghi một trường hợp không được sleep.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Nếu device bị unbind lúc file đang mở, callback còn dùng vùng nhớ nào?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
