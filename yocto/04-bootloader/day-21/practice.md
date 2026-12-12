# Thực hành · U-Boot và Pi 5

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Làm checklist xác minh U-Boot trong hướng dẫn build. Ghi provider, version, machine override và bằng chứng hỗ trợ.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-recipes 'u-boot*'
git -C ../meta-raspberrypi grep -in 'u-boot' -- conf/machine | head -25
```

**Kết quả mong đợi**  
Ghi kết luận có nguồn hoặc trạng thái chưa xác nhận trên Pi 5.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi kết luận có nguồn hoặc trạng thái chưa xác nhận trên Pi 5. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
