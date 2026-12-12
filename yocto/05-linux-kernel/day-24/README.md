# Ngày 24 · Kiến trúc kernel

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 25](../../05-linux-kernel/day-25/README.md)

## Mục tiêu

Ghi kernel release và ba ví dụ gắn với subsystem.

## Kiến thức

Kernel cung cấp syscall, scheduler, VFS và quản lý bộ nhớ. /proc phản ánh một phần các subsystem này. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi kernel release và ba ví dụ gắn với subsystem.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Chọn một dòng trong mỗi file và mô tả subsystem tạo ra nó.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
uname -r
head -5 /proc/meminfo
head -5 /proc/filesystems
head -5 /proc/interrupts
```

**Kết quả mong đợi**  
Ghi kernel release và ba ví dụ gắn với subsystem.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Trong lần đọc /proc/meminfo, dữ liệu đến từ đâu?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
