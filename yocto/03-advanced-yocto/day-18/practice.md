# Thực hành · Wic và partition

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm file WKS đang được chọn rồi đối chiếu từng part với thẻ đã boot.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -e bsp-lab-image | grep -E '^(WKS_FILE|WKS_FULL_PATH|IMAGE_FSTYPES)='
find ../meta-raspberrypi -name '*.wks*'
```

**Kết quả mong đợi**  
Vẽ đúng thứ tự phân vùng và ghi loại filesystem.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Vẽ đúng thứ tự phân vùng và ghi loại filesystem. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
