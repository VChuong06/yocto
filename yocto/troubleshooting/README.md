# Chẩn đoán theo tầng

[Build](../roadmap/build.md) · [Overlay](../device-tree-overlays/README.md) · [Rollback](../09-ab-update/runbook.md)

| Triệu chứng | Nguyên nhân cần kiểm tra | Cách sửa và xác minh |
|---|---|---|
| PC đứng khi build | Swap thrashing hoặc OOM | PC chạy vmstat 2, free -h, sudo journalctl -k -b. Nếu có OOM, giảm 1/-j1 rồi resume cùng target |
| No space left | Hết GB hoặc inode | PC chạy df -h và df -i. Dọn artifact cũ đã sao lưu, giữ downloads và sstate |
| Task vẫn chạy lâu | Đang link, fetch chậm hoặc chờ I/O | PC kiểm tra htop, log.do_* và network. Ctrl+C một lần để dừng có trật tự |
| Nothing PROVIDES | Thiếu layer hoặc sai branch | BB chạy bitbake-layers show-layers và show-recipes. Sửa BBLAYERS, xác minh lại |
| User namespace denied | AppArmor hoặc policy host | Xem journal kernel của PC, kiểm tra policy Ubuntu với quản trị viên hoặc dùng build host được phép |
| Kernel chờ root | root= sai hoặc controller chưa sẵn sàng | Đối chiếu cmdline với partition table và log MMC |
| App không chạy | Unit chưa enable hoặc ExecStart sai | Pi chạy systemctl cat pi-health, journalctl -b -u pi-health. Thử ExecStart bằng tay |
| Invalid module format | ABI khác | So modinfo và uname -r. Flash driver image build cùng kernel |
| /dev/pi_lab thiếu | Overlay chưa nạp hoặc probe lỗi | Kiểm tra node live trước, sau đó modalias, symlink và dmesg |
| B không quay về A | Health check không chạy hoặc /data chưa mount | Pi xem journalctl -b -u pi-trial và findmnt /data. Kiểm tra slot mặc định |

## Resume từ terminal mới trên PC

```bash
cd ~/pi5-work
source poky/oe-init-build-env build
bitbake core-image-minimal
```

Thay target cuối bằng đúng image gặp lỗi. Nếu task lỗi lặp lại, lưu đường dẫn log task cùng revision thay vì clean toàn bộ.
