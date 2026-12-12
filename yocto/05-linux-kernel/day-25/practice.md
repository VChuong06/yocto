# Thực hành · Source tree

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm đường dẫn source và build thực tế. Chạy patch trước khi đọc tree.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -c patch virtual/kernel
bitbake -e virtual/kernel | grep -E '^(S|B|PN|PV|SRCREV)='
```

**Kết quả mong đợi**  
Tìm được drivers, arch/arm64, include và revision nguồn kernel.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Tìm được drivers, arch/arm64, include và revision nguồn kernel. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
