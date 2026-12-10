# 06 · Kernel module và driver binding

## 1. Mục tiêu

Đóng gói module thử nghiệm rồi quan sát một driver thật đã bind.

## 2. Kiến thức cần hiểu

Kernel config chọn built-in (=y) hoặc module (=m). Class module dùng kernel build tree tương ứng với image. pi-hello chỉ có init/exit. Binding xuất hiện khi driver thực sự nhận thiết bị.

## 3. Thực hành

**PC** · Trong ~/yocto-pi5/build/conf/local.conf thêm một lần:
~~~bitbake
IMAGE_INSTALL:append:pn-pi-health-image = " kernel-module-pi-hello"
~~~
~~~bash
cd ~/yocto-pi5
source poky/oe-init-build-env build
bitbake pi-hello
bitbake pi-health-image
oe-pkgdata-util find-path "*/pi-hello.ko*"
~~~
Nếu package backend dùng tên có kernel version, tìm tên bằng oe-pkgdata-util list-pkgs | grep pi-hello. Flash image mới như bài 04. **Pi**
~~~sh
modinfo pi-hello
modprobe pi-hello
lsmod | grep pi_hello
rmmod pi_hello
insmod "$(modinfo -n pi-hello)"
rmmod pi_hello
dmesg | grep pi-hello
for device in /sys/bus/platform/devices/*; do
    if [ -L "$device/driver" ]; then
        echo "$device -> $(readlink -f "$device/driver")"
        break
    fi
done
~~~
Mong đợi hai cặp loaded/unloaded và một thiết bị có symlink driver. Nếu kernel nén module và insmod trên target không hỗ trợ codec, modprobe dùng kmod cùng cấu hình image.

## 4. Checkpoint

- [ ] Nạp/gỡ module build cùng kernel.
- [ ] Có ví dụ một device thật đã bind và phân biệt được với lsmod.

## 5. Lỗi thường gặp

Invalid module format → so uname -r với modinfo -F vermagic pi-hello. Unknown symbol → xem dmesg và dependency.

## 6. Bài tập mở rộng

Trên PC chạy bitbake -c menuconfig virtual/kernel, tìm CONFIG_MODULES và thoát không lưu.

## 7. Bài kế tiếp

[07-ab-update-project](07-ab-update-project.md)
