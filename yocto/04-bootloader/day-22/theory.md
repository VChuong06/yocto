# Rootfs và dữ liệu bền vững · Lý thuyết

tmpfs mất nội dung khi reboot. Một mount riêng có thể tồn tại qua thay đổi rootfs.

## Từ cơ chế đến quan sát

Lập bảng mountpoint, source và kỳ vọng sau reboot. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Dùng /var có luôn giữ được dữ liệu qua đổi slot không?

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) · [Thực hành](practice.md)
