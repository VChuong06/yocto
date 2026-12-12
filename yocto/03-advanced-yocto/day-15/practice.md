# Thực hành · Image riêng

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Build bsp-lab-image trên PC rồi ghi thẻ theo hướng dẫn. Kiểm tra first boot trực tiếp trên Pi.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
cat /proc/1/comm
systemctl is-enabled pi-health
journalctl -b -u pi-health -n 8 --no-pager
```

**Kết quả mong đợi**  
PID 1 là systemd, service enabled, có mẫu sau boot.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | PID 1 là systemd, service enabled, có mẫu sau boot. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
