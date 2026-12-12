# Thực hành · Character device

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Theo dõi read callback và thử app C với file mô phỏng trước khi dùng device thật.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```bash
make -C applications
printf 'pi-lab ready\n' >/tmp/pi-lab-test
applications/read-device /tmp/pi-lab-test
```

**Kết quả mong đợi**  
Chương trình in pi-lab ready và kết thúc khi EOF.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Chương trình in pi-lab ready và kết thúc khi EOF. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
