# Thực hành · Distro policy

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc cấu hình poky và tìm nơi khai báo INIT_MANAGER. Phác thảo một .conf có require conf/distro/poky.conf.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -e bsp-lab-image | grep -E '^(DISTRO|DISTRO_FEATURES|INIT_MANAGER|MACHINE)='
```

**Kết quả mong đợi**  
Ghi một policy, một thuộc tính phần cứng và lý do tách chúng.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi một policy, một thuộc tính phần cứng và lý do tách chúng. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
