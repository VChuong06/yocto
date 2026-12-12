# Debugging · ngày 37–40

[Trang chủ](../README.md) · [Từ khóa](../keywords/08-debugging.md) · [Bảng đo](../benchmarks/README.md)

## Mục tiêu

Khoanh vùng lỗi và đo ảnh hưởng của đúng một thay đổi.

```mermaid
flowchart TD
    n0["Hiện tượng"] --> n1["Giả thuyết"] --> n2["Phép thử"] --> n3["Đo lại"]
```

## Kiến thức

- [ ] GDB
- [ ] journal
- [ ] dmesg
- [ ] RAM khả dụng
- [ ] boot timing

## Bài thực hành

- [37 · GDB cho user space](day-37/README.md) — Build có symbol và dừng ở main. Cài gdb trên PC nếu thiếu.
- [38 · Debug probe](day-38/README.md) — So log pi-hello với pi-lab, kiểm tra modalias của device ảo.
- [39 · Benchmark RAM](day-39/README.md) — Dừng thay đổi cấu hình, lấy năm mẫu và ghi điều kiện vào benchmarks.
- [40 · Thời gian boot](day-40/README.md) — Lấy timestamp monotonic của mẫu đầu. Lặp ba lần boot ở cùng cấu hình.

## Sản phẩm

Một lỗi tái hiện được và bảng trước/sau có điều kiện đo.

## Definition of Done

- [ ] Có ba boot ID và ba timestamp với cùng mốc chuẩn.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/)
