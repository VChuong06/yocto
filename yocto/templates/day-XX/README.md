# Ngày XX · [Tên bài]

[Giai đoạn](../../roadmap/README.md) · [Tiến độ](../../PROGRESS.md) · [Lý thuyết](theory.md) · [Thực hành](practice.md) · [Lỗi](troubleshooting.md) · [Nhật ký](notes.md)

## Mục tiêu

Sau buổi học, tôi có thể [thao tác] trên [host/board] và chứng minh bằng [log]. Ví dụ ngày 01: phân biệt kernel release, distro và kiến trúc.

## Kiến thức

Ghi cơ chế, đầu vào, đầu ra và giới hạn. Ví dụ: uname đọc thông tin kernel đang chạy, còn /etc/os-release mô tả user space.

## Checklist

- [ ] Dự đoán kết quả trước khi chạy.
- [ ] Lưu lệnh và phiên bản.
- [ ] Kiểm tra kết quả bằng một quan sát độc lập.
- [ ] Ghi kết luận, thời gian, commit và cập nhật PROGRESS.md.

## Lệnh thực hành mẫu

PC Ubuntu, tại thư mục ngày học:

~~~bash
uname -m
uname -r
cat /etc/os-release
~~~

## Kết quả mong đợi

PC x86_64 báo x86_64. Trên Pi 5 boot image 64-bit, mong đợi aarch64. Ghi output thật vào logs/result.txt.

## Tự kiểm tra

- Có thể kết luận điều gì từ kết quả?
- Nếu kết quả lệch dự đoán, thành phần nào cần kiểm tra đầu tiên?

## Tài liệu tham khảo

[Linux man-pages](https://man7.org/linux/man-pages/) · [Ví dụ ngày 01](../../01-embedded-linux/day-01/README.md)

## Thời gian thực tế và tự đánh giá

Ngày ___ · Học ___ phút · Chờ build ___ phút · Mức ___/5 (1 cần hướng dẫn, 3 tự làm lại, 5 tự giải thích và sửa lỗi).
