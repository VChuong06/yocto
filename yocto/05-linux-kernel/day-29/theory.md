# Tích hợp module vào image · Lý thuyết

Kernel module cần đúng ABI của kernel đang chạy. modprobe xử lý dependency.

## Từ cơ chế đến quan sát

Có log init và exit, kernel release phù hợp. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Phân biệt invalid module format với module not found thế nào?

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [Thực hành](practice.md)
