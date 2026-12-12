# Kernel memory và context · Lý thuyết

User pointer phải được truy cập bằng API an toàn. Một thao tác có thể sleep cần đúng context.

## Từ cơ chế đến quan sát

Vẽ luồng copy dữ liệu và ghi một trường hợp không được sleep. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Nếu device bị unbind lúc file đang mở, callback còn dùng vùng nhớ nào?

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [Thực hành](practice.md)
