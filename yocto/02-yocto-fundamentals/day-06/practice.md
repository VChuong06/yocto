# Thực hành · Chọn BSP và chuẩn bị host

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Làm mục Chuẩn bị trong hướng dẫn build. Lưu SHA và kiểm tra RAM, swap, disk.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
free -h
swapon --show
df -h "$HOME"
git -C ~/pi5-work/poky rev-parse HEAD
git -C ~/pi5-work/meta-raspberrypi rev-parse HEAD
```

**Kết quả mong đợi**  
Có hai SHA và file raspberrypi5.conf. Đã kiểm tra giới hạn RAM.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có hai SHA và file raspberrypi5.conf. Đã kiểm tra giới hạn RAM. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
