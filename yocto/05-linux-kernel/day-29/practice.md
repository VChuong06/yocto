# Thực hành · Tích hợp module vào image

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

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

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có log init và exit, kernel release phù hợp. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
