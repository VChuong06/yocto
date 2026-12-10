# 03 · Layer và recipe

## 1. Mục tiêu

Build package ARM64 từ cùng bộ source đã thử trên PC.

## 2. Kiến thức cần hiểu

layer.conf đưa recipe vào BBFILES. SRC_URI liệt kê đầu vào để BitBake theo dõi thay đổi. FILESEXTRAPATHS trỏ đến src/pi-health trong repo. do_compile gọi make với cross-compiler. do_install đặt file vào staging root ${D} trước khi tách package.

## 3. Thực hành

**PC**
~~~bash
cd ~/yocto-pi5
source poky/oe-init-build-env build
bitbake-layers show-recipes pi-health
bitbake -e pi-health | grep -E '^(CC|S|D|TARGET_ARCH)='
bitbake pi-health
oe-pkgdata-util list-pkg-files pi-health
~~~
Mong đợi provider từ meta-pi-health, TARGET_ARCH=aarch64 và danh sách có /usr/bin/pi-health. Makefile lấy $(CC), $(CFLAGS), $(LDFLAGS) để dùng đúng compiler, sysroot và linker flags từ recipe. S = "${WORKDIR}" áp dụng cho cách unpack source local của Scarthgap.

## 4. Checkpoint

- [ ] BitBake tìm thấy recipe.
- [ ] Package chứa /usr/bin/pi-health.
- [ ] Phân biệt được thư mục staging với / của PC.

## 5. Lỗi thường gặp

Nothing PROVIDES → xem show-layers. Unable to get checksum → giữ nguyên vị trí src cạnh meta-pi-health. installed-vs-shipped → xem đường dẫn trong do_install và FILES.

## 6. Bài tập mở rộng

Đổi một chuỗi thông báo lỗi, build lại rồi xem task nào chạy lại.

## 7. Bài kế tiếp

[04-custom-image-systemd](04-custom-image-systemd.md)
