# Ngày 29 · Tích hợp module vào image

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 30](../../06-device-tree/day-30/README.md)

## Mục tiêu

Có log init và exit, kernel release phù hợp.

## Kiến thức

Kernel module cần đúng ABI của kernel đang chạy. modprobe xử lý dependency. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có log init và exit, kernel release phù hợp.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Build và flash bsp-driver-image theo hướng dẫn. Thử nạp gỡ pi-hello trên Pi.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
uname -r
modinfo -F vermagic pi-hello
modprobe pi-hello
rmmod pi_hello
dmesg | grep pi-hello
```

**Kết quả mong đợi**  
Có log init và exit, kernel release phù hợp.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Phân biệt invalid module format với module not found thế nào?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
