# Thực hành · Kconfig và Kbuild

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm CONFIG_MODULES trong cấu hình đã sinh. Với menuconfig hãy thoát không lưu khi chỉ khảo sát.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -c configure virtual/kernel
dir=$(bitbake -e virtual/kernel | sed -n 's/^B="\(.*\)"$/\1/p')
grep '^CONFIG_MODULES=' "$dir/.config"
```

**Kết quả mong đợi**  
Giải thích y, m, unset và xác nhận hỗ trợ modules của target.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Giải thích y, m, unset và xác nhận hỗ trợ modules của target. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
