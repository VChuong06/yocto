# Lộ trình từng ngày

[Theo giai đoạn](README.md) · [Tiến độ](../PROGRESS.md)

| Ngày và bài học | Nơi chạy | Kiểm chứng |
|---|---|---|
| [01 · Kiểm kê hệ thống](../01-embedded-linux/day-01/README.md) | PC | Lưu được ba thông tin và dự đoán aarch64 trên Pi. |
| [02 · Filesystem và mount](../01-embedded-linux/day-02/README.md) | PC | Xác định nguồn của / và hai filesystem ảo. |
| [03 · System call và lỗi](../01-embedded-linux/day-03/README.md) | PC | Có ba mẫu và mã lỗi 2 cho chu kỳ 0. |
| [04 · ELF và cross-compilation](../01-embedded-linux/day-04/README.md) | PC | Ghi được x86-64 và AArch64 trên PC x86_64. |
| [05 · Service và journal](../01-embedded-linux/day-05/README.md) | PC | Xác định ba mẫu và trạng thái kết thúc trong journal. |
| [06 · Chọn BSP và chuẩn bị host](../02-yocto-fundamentals/day-06/README.md) | PC | Có hai SHA và file raspberrypi5.conf. Đã kiểm tra giới hạn RAM. |
| [07 · Build đầu tiên](../02-yocto-fundamentals/day-07/README.md) | BB | Task Summary kết thúc thành công hoặc ghi rõ task lỗi và đánh dấu đang học. |
| [08 · Deploy và boot](../02-yocto-fundamentals/day-08/README.md) | Pi | aarch64 và xác định được source của root filesystem. |
| [09 · BitBake task](../02-yocto-fundamentals/day-09/README.md) | BB | Chỉ ra ba task và đường dẫn log nếu task chạy. |
| [10 · Biến và override](../02-yocto-fundamentals/day-10/README.md) | BB | Ghi MACHINE, distro và một package có trong danh sách. |
| [11 · Layer discovery](../02-yocto-fundamentals/day-11/README.md) | BB | Provider trỏ tới meta-custom. |
| [12 · Recipe ứng dụng](../02-yocto-fundamentals/day-12/README.md) | BB | Tìm thấy /usr/bin/pi-health và service unit. |
| [13 · Append và patch](../03-advanced-yocto/day-13/README.md) | BB | Lưu một cặp recipe và append thực tế, nêu cách nhận ra append không khớp. |
| [14 · Class và include](../03-advanced-yocto/day-14/README.md) | BB | Nối được biến service trong recipe với unit trong package. |
| [15 · Image riêng](../03-advanced-yocto/day-15/README.md) | Pi | PID 1 là systemd, service enabled, có mẫu sau boot. |
| [16 · Distro policy](../03-advanced-yocto/day-16/README.md) | BB | Ghi một policy, một thuộc tính phần cứng và lý do tách chúng. |
| [17 · SDK và devtool](../03-advanced-yocto/day-17/README.md) | BB | Lưu task và đường dẫn deploy dự kiến. Nếu đủ chỗ chạy bitbake -c populate_sdk bsp-lab-image. |
| [18 · Wic và partition](../03-advanced-yocto/day-18/README.md) | BB | Vẽ đúng thứ tự phân vùng và ghi loại filesystem. |
| [19 · Boot ROM và EEPROM](../04-bootloader/day-19/README.md) | Pi | Tách được bằng chứng trước kernel và sau khi kernel chạy. |
| [20 · Kernel command line](../04-bootloader/day-20/README.md) | Pi | Xác định root, kiểu filesystem và console nếu có. |
| [21 · U-Boot và Pi 5](../04-bootloader/day-21/README.md) | BB | Ghi kết luận có nguồn hoặc trạng thái chưa xác nhận trên Pi 5. |
| [22 · Rootfs và dữ liệu bền vững](../04-bootloader/day-22/README.md) | Pi | Lập bảng mountpoint, source và kỳ vọng sau reboot. |
| [23 · Khoanh vùng lỗi boot](../04-bootloader/day-23/README.md) | Pi | Có bảng triệu chứng, bằng chứng và bước chẩn đoán cho ba lỗi. |
| [24 · Kiến trúc kernel](../05-linux-kernel/day-24/README.md) | Pi | Ghi kernel release và ba ví dụ gắn với subsystem. |
| [25 · Source tree](../05-linux-kernel/day-25/README.md) | BB | Tìm được drivers, arch/arm64, include và revision nguồn kernel. |
| [26 · Kconfig và Kbuild](../05-linux-kernel/day-26/README.md) | BB | Giải thích y, m, unset và xác nhận hỗ trợ modules của target. |
| [27 · Module đầu tiên](../05-linux-kernel/day-27/README.md) | BB | Lưu tên package module và vị trí .ko theo pkgdata. |
| [28 · Kernel memory và context](../05-linux-kernel/day-28/README.md) | PC | Vẽ luồng copy dữ liệu và ghi một trường hợp không được sleep. |
| [29 · Tích hợp module vào image](../05-linux-kernel/day-29/README.md) | Pi | Có log init và exit, kernel release phù hợp. |
| [30 · Đọc Device Tree](../06-device-tree/day-30/README.md) | Pi | Ghi model, một compatible và path của node. |
| [31 · Tạo overlay](../06-device-tree/day-31/README.md) | PC | PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot. |
| [32 · Driver binding](../07-device-drivers/day-32/README.md) | Pi | Ghi cặp device và driver thật trên board. |
| [33 · Character device](../07-device-drivers/day-33/README.md) | PC | Chương trình in pi-lab ready và kết thúc khi EOF. |
| [34 · Platform driver](../07-device-drivers/day-34/README.md) | Pi | Có device đã bind và dòng pi-lab ready. |
| [35 · Giao tiếp quanh RP1](../07-device-drivers/day-35/README.md) | Pi | Lưu hai ví dụ controller hoặc bus, cùng giới hạn khi chưa gắn ngoại vi. |
| [36 · Tích hợp toàn bộ đường đọc](../07-device-drivers/day-36/README.md) | Pi | Có bằng chứng từ DT, binding và application trong cùng boot. |
| [37 · GDB cho user space](../08-debugging/day-37/README.md) | PC | Có breakpoint và backtrace chỉ đến file C. |
| [38 · Debug probe](../08-debugging/day-38/README.md) | Pi | Ghi kết quả hoặc tra device path thực trong symlink nếu kernel đặt tên khác. |
| [39 · Benchmark RAM](../08-debugging/day-39/README.md) | Pi | Có năm giá trị, đơn vị KiB và median tính từ chuỗi đã sắp tăng. |
| [40 · Thời gian boot](../08-debugging/day-40/README.md) | Pi | Có ba boot ID và ba timestamp với cùng mốc chuẩn. |
| [41 · Thiết kế slot](../09-ab-update/day-41/README.md) | Pi | Có sơ đồ p1 đến p4, điều kiện rollback và kế hoạch phục hồi bằng thẻ tốt. |
| [42 · Update vào slot rảnh](../09-ab-update/day-42/README.md) | PC | Mô phỏng giữ B, lab thật ghi được artifact đúng slot khi đủ điều kiện. |
| [43 · Kiểm tra ứng dụng và rollback](../09-ab-update/day-43/README.md) | PC | Mô phỏng trở về A. Chỉ đánh dấu board đạt khi có log boot B và boot A sau đó. |
| [44 · Fault injection](../09-ab-update/day-44/README.md) | Pi | Có đường lỗi, boot ID khác nhau, root sau rollback và dữ liệu đúng. |
| [45 · Đóng gói portfolio](../09-ab-update/day-45/README.md) | PC | README liên kết log thật, bảng đo có đơn vị và ghi rõ các thử nghiệm còn thiếu. |
