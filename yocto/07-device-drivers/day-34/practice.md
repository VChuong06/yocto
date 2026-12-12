# Thực hành · Platform driver

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Dùng driver image và overlay ngày 31. Nạp module và đọc device.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
modprobe pi-lab
ls -l /dev/pi_lab
cat /dev/pi_lab
ls -l /sys/bus/platform/drivers/pi-lab
```

**Kết quả mong đợi**  
Có device đã bind và dòng pi-lab ready.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có device đã bind và dòng pi-lab ready. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
