# Thuật ngữ tra nhanh

| Thuật ngữ | Ý nghĩa trong repo |
|---|---|
| Build host / target | PC chạy công cụ build / Pi 5 chạy kết quả ARM64 |
| Poky | Reference distribution và checkout tích hợp OE-Core, BitBake và metadata |
| BitBake / task | Build engine / đơn vị công việc như do_fetch, do_compile, do_install |
| Recipe (.bb) | Mô tả source, dependency, cách build, cài và đóng gói một thành phần |
| Layer | Thư mục tập hợp metadata, có conf/layer.conf |
| BSP / MACHINE | Board Support Package / tên cấu hình máy đích, ở đây là raspberrypi5 |
| Cross-compiler / sysroot | Compiler chạy trên PC sinh binary cho Pi / tập header và library dành cho target |
| DL_DIR / sstate | Thư mục tải source / cache đầu ra task theo signature |
| BBLAYERS / IMAGE_INSTALL | Layer BitBake đọc / package đưa vào root filesystem |
| D | Staging directory tạm để do_install đặt file trước khi tạo package |
| Wic / WKS | Công cụ tạo disk image / file mô tả layout phân vùng |
| Bootloader / Device Tree | Thành phần nạp hệ thống / cấu trúc mô tả phần cứng cho kernel |
| rootfs / PID 1 | Filesystem gắn vào / / tiến trình đầu tiên trong user space |
| Module / binding | Mã nạp vào kernel lúc chạy / quan hệ giữa một driver và device cụ thể |
| Slot / tryboot / rollback | Bản hệ thống A hoặc B / boot thử một lần / quay về phiên bản tốt |
| Health check | Phép thử hành vi ứng dụng để quyết định xử lý trial |
| Signed bundle | Gói cập nhật được kiểm tra bằng khóa công khai tin cậy của thiết bị |
