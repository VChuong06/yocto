# Linux Kernel · ngày 24–29

[Trang chủ](../README.md) · [Từ khóa](../keywords/05-linux-kernel.md) · [Hướng dẫn build](../roadmap/build.md)

## Mục tiêu

Theo dõi một kernel configuration và đóng gói module ngoài cây.

```mermaid
flowchart TD
    n0["Kconfig"] --> n1["Kbuild"] --> n2["Module"] --> n3["Kernel log"]
```

## Kiến thức

- [ ] Kconfig
- [ ] Kbuild
- [ ] vermagic
- [ ] module lifecycle
- [ ] kernel memory
- [ ] kernel recipe

## Bài thực hành

- [24 · Kiến trúc kernel](day-24/README.md) — Chọn một dòng trong mỗi file và mô tả subsystem tạo ra nó.
- [25 · Source tree](day-25/README.md) — Tìm đường dẫn source và build thực tế. Chạy patch trước khi đọc tree.
- [26 · Kconfig và Kbuild](day-26/README.md) — Tìm CONFIG_MODULES trong cấu hình đã sinh. Với menuconfig hãy thoát không lưu khi chỉ khảo sát.
- [27 · Module đầu tiên](day-27/README.md) — Đọc module pi-hello, build qua recipe và tìm package tạo ra.
- [28 · Kernel memory và context](day-28/README.md) — Đọc driver mẫu. Theo luồng read từ user space tới simple_read_from_buffer và tìm cách quản lý lifetime.
- [29 · Tích hợp module vào image](day-29/README.md) — Build và flash bsp-driver-image theo hướng dẫn. Thử nạp gỡ pi-hello trên Pi.

## Sản phẩm

Kernel release, package module và hai dòng log nạp/gỡ.

## Definition of Done

- [ ] Có log init và exit, kernel release phù hợp.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)
