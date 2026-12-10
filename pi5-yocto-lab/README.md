# Embedded Linux trên Raspberry Pi 5

**Phiên bản giả định:** Yocto Project 5.0 LTS Scarthgap, Poky và meta-raspberrypi cùng nhánh scarthgap. Build host chạy Ubuntu 22.04 hoặc 24.04 LTS x86_64. Target là Raspberry Pi 5 8 GB, aarch64, MACHINE = "raspberrypi5".

## Đầu ra

Tự build một image có dịch vụ C đọc uptime và RAM khả dụng. Sau đó triển khai A/B trên thẻ thử nghiệm. Khi v2 boot được nhưng dịch vụ lỗi, Pi phải tự quay về v1, đọc được dữ liệu đã ghi trước cập nhật và để lại log giải thích quyết định rollback.

## Thiết bị và dung lượng

- PC 12 GB RAM, 4–8 core, mạng để tải source. Dùng filesystem Linux trên SSD. Repo giả định ext4 cho swapfile.
- Ngân sách ban đầu 100–150 GB trống. Swap mới chiếm thêm 16 GiB nếu đặt cùng ổ. Ưu tiên đầu trên của khoảng này. Đo dung lượng thực sau khi cấp swap.
- Pi 5, nguồn phù hợp, microSD có thể ghi đè, đầu đọc thẻ, màn hình và bàn phím cho lần boot đầu. Giữ một thẻ boot tốt nếu có.
- Image đầu dùng C và console. Để Rust, LLVM/Clang, Chromium và QtWebEngine sang giai đoạn có nhu cầu cụ thể.

## Cách dùng

1. Lưu repo tại ~/yocto-pi5/pi5-yocto-lab. Đặt poky/, meta-raspberrypi/, build/ và cache/ cạnh repo. Chỉ push thư mục pi5-yocto-lab.
2. Bắt đầu ở bài 00. Lệnh **PC** chạy bằng Bash trên Ubuntu. Lệnh **Pi** chạy trên console của board. Chạy BitBake bằng tài khoản thường.
3. Đi theo từng checkpoint. Output trong tài liệu là kết quả mong đợi. Tên thiết bị, số đo và commit phụ thuộc máy thực tế.
4. Khi demo, ghi lại commit repo và hai upstream, phiên bản image, cấu hình host, log hai lần boot và thời gian phục hồi. Chỉ ghi kết quả đã đo vào CV.

## Tiến độ

| Xong | Bài | Bằng chứng để đánh dấu |
|---|---|---|
| [ ] | [00 · Host](docs/00-setup-host.md) | Đủ swap, biết dung lượng còn lại và xác nhận hai branch |
| [ ] | [01 · Build và boot](docs/01-build-and-boot.md) | Login console, uname -m và findmnt / trên Pi |
| [ ] | [02 · Ứng dụng C](docs/02-c-app-pi-health.md) | Chạy trên PC, tham số lỗi trả mã thoát khác 0 |
| [ ] | [03 · Layer và recipe](docs/03-layer-and-recipe.md) | Package chứa /usr/bin/pi-health |
| [ ] | [04 · Image và systemd](docs/04-custom-image-systemd.md) | Boot thẻ mới, đọc được mẫu đầu tiên từ journal |
| [ ] | [05 · Boot path](docs/05-pi5-boot-path.md) | Lần theo root= đến root filesystem thật |
| [ ] | [06 · Kernel và driver](docs/06-kernel-and-driver.md) | Nạp/gỡ module và chỉ ra một driver đã bind trong sysfs |
| [ ] | [07 · A/B update](docs/07-ab-update-project.md) | Pi tự rollback, dữ liệu còn nguyên, có log và thời gian đo |

Tra [lỗi theo giai đoạn](docs/troubleshooting.md) và [thuật ngữ](docs/glossary.md) trong lúc làm bài.

## Các điểm bắt đầu trong source

- scripts/setup.sh áp dụng hai file cấu hình mẫu sau khi lưu bản cũ. Cấu hình mẫu dùng systemd, 2 task, -j2 và cache chung.
- scripts/build.sh nhận một target. scripts/flash.sh yêu cầu xác nhận cả ổ thẻ bằng tên thiết bị.
- src/pi-health là nguồn duy nhất cho ứng dụng trên PC và recipe cross-compile.
- meta-pi-health/wic/pi-lab-ab.wks, pi-ab-image và pi-ab-bad-image thuộc bài 07. Bài lab cập nhật rootfs với kernel dùng chung. Image thứ hai có lỗi chủ động để kiểm tra rollback.
