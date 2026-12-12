# Script

- `bash scripts/create-yocto.sh ~/yocto-new` tạo bản mẫu bằng Bash. File cũ giống hệt được bỏ qua. File khác nội dung được giữ lại và bản đề xuất nằm trong thư mục tạm in cuối lệnh. So sánh bằng diff trước khi merge.
- `bash scripts/update-progress.sh` tính lại badge từ PROGRESS.md. Với README tùy biến, giữ dòng badge từ bản mẫu.
- `python3 scripts/check-links.py` kiểm tra đường dẫn Markdown nội bộ dạng inline, bỏ qua block code, URL bên ngoài và anchor. CI chạy cùng script, cần Python 3.10+.
- `bash scripts/simulate-ab.sh fail` thử nhánh lỗi bằng file tạm.

Script khởi tạo là snapshot của bản mẫu, không tự thu thập log hay commit lên GitHub.
