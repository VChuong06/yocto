# Tra lỗi theo giai đoạn

| Giai đoạn và triệu chứng | Thu bằng chứng | Cách sửa và kiểm tra lại |
|---|---|---|
| Host thiếu RAM, cc1 bị Killed | PC: free -h, vmstat 2, sudo journalctl -k -b | Giảm BB_NUMBER_THREADS xuống 1 và PARALLEL_MAKE xuống -j1, kích hoạt swap rồi chạy lại cùng target |
| Ubuntu 24.04 báo user namespaces hoặc AppArmor | PC: sudo journalctl -k -b, xem DENIED và tên chương trình | Đối chiếu chính sách user namespace của quản trị viên với [Yocto System Requirements](https://docs.yoctoproject.org/scarthgap/ref-manual/system-requirements.html). Nếu host bị quản lý, dùng host Ubuntu 22.04 được phép build |
| Build dừng vì disk monitor | PC: df -h và df -i trong build/ | Tăng chỗ trên filesystem bị báo. Giữ cache và resume cùng target |
| Fetcher failure | PC: đọc log.do_fetch của recipe thất bại | Kiểm tra DNS, URL, proxy của host. Sau khi mạng phục hồi chạy lại BitBake |
| Nothing PROVIDES hoặc file:// thiếu | PC: bitbake-layers show-layers, bitbake-layers show-recipes | Khôi phục cấu trúc repo và kiểm tra branch. Chạy lại lệnh đầu tiên bị lỗi |
| Task compile thất bại | PC: đọc log.do_compile ở đường dẫn BitBake in ra | Tìm lỗi compiler đầu tiên. Nếu cần giữ workdir của app thêm RM_WORK_EXCLUDE += "pi-health" vào local.conf trước khi build |
| Không thấy thẻ trong flash.sh | PC: lsblk -o NAME,SIZE,MODEL,TRAN,RM,MOUNTPOINTS | Dùng đầu đọc USB, unmount đúng phân vùng. Đối chiếu tên ổ trước khi nhập ERASE |
| Boot dừng ở waiting for root | Pi: quan sát console. PC: xem cmdline.txt ở FAT | So root= với layout Wic. Thử thẻ boot tốt để tách lỗi phần cứng |
| Service failed | Pi: journalctl -b -u pi-health | Chạy ExecStart bằng tay, xác nhận binary, quyền và tham số |
| Module invalid format | Pi: uname -r và modinfo pi-hello | Flash lại image chứa module build cùng kernel |
| A/B mất log hoặc B không reboot | Pi: findmnt /data, journalctl -u pi-trial -b | Xác nhận nguồn p4. Kiểm tra root= thực tế và boot ID trong từng log |
