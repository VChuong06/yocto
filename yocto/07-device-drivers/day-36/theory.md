# Tích hợp toàn bộ đường đọc · Lý thuyết

Ứng dụng chỉ phụ thuộc vào ABI /dev/pi_lab. Driver chịu trách nhiệm tạo device sau probe.

## Từ cơ chế đến quan sát

Có bằng chứng từ DT, binding và application trong cùng boot. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
App nên làm gì nếu driver khởi động muộn?

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [Thực hành](practice.md)
