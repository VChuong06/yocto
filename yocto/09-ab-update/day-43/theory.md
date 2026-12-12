# Kiểm tra ứng dụng và rollback · Lý thuyết

Dịch vụ có thể active nhưng chưa ghi được mẫu. Dùng mẫu mới thuộc boot hiện tại làm tín hiệu.

## Từ cơ chế đến quan sát

Mô phỏng trở về A. Chỉ đánh dấu board đạt khi có log boot B và boot A sau đó. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Nếu kernel treo trước PID 1 thì ai kích hoạt reboot?

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html) · [Thực hành](practice.md)
