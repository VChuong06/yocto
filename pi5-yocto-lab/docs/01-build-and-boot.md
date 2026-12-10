# 01 · Build và boot

## 1. Mục tiêu

Đưa core-image-minimal lên thẻ microSD và đăng nhập console.

## 2. Kiến thức cần hiểu

BitBake chọn recipe bằng layer và chọn cấu hình board bằng MACHINE. Wic tạo cả bảng phân vùng. Image đầu tiên đã thêm findmnt và cho phép root login qua console lab.

## 3. Thực hành

**PC** · Giải nén sao cho repo nằm đúng đường dẫn bên dưới. Chạy setup sau bài 00. Script lưu cấu hình cũ thành .before-lab rồi áp dụng hai file mẫu. Nếu bạn đã chỉnh cache hoặc song song, merge các chỉnh sửa vào cấu hình mới trước khi build.

~~~bash
cd ~/yocto-pi5/pi5-yocto-lab
./scripts/setup.sh
cd ~/yocto-pi5
source poky/oe-init-build-env build
bitbake-layers show-layers
bitbake -e core-image-minimal | grep -E '^(MACHINE|BB_NUMBER_THREADS|PARALLEL_MAKE|DL_DIR|SSTATE_DIR)='
bitbake core-image-minimal
ls -lh tmp/deploy/images/raspberrypi5/*wic.bz2
~~~

Mong đợi layer raspberrypi và pihealth xuất hiện, MACHINE là raspberrypi5, build kết thúc không có failed task. Để flash, cắm đầu đọc rồi chạy trên PC:

~~~bash
lsblk -o NAME,PATH,MODEL,SIZE,TRAN,MOUNTPOINTS
read -rp 'File .wic.bz2 của core-image-minimal (đường dẫn đầy đủ): ' image
read -rp 'Đường dẫn cả ổ thẻ từ lsblk: ' card
~/yocto-pi5/pi5-yocto-lab/scripts/flash.sh "$image" "$card"
~~~

Nếu desktop tự mount thẻ, eject/unmount từng filesystem của thẻ trước khi chạy lại. Xác nhận tên thiết bị, model, dung lượng. Gắn thẻ vào Pi, cắm HDMI và bàn phím, cấp nguồn. Đăng nhập root trên console.

**Pi** · Chạy:

~~~sh
uname -m
findmnt /
cat /etc/os-release
~~~

Mong đợi aarch64, root trên phân vùng thẻ thứ hai và hệ thống Poky.

## 4. Checkpoint

- [ ] Có log build thành công và tên image.
- [ ] Đăng nhập được qua console.
- [ ] Đọc được aarch64 và thiết bị chứa /.

## 5. Lỗi thường gặp

No compatible machine → kiểm tra branch, layer và MACHINE. Không có login → dùng bảng chẩn đoán bài 05. Flash bị từ chối → xem các mountpoint trên đúng đầu đọc.

## 6. Bài tập mở rộng

Reboot và đối chiếu root trước/sau. Ghi SHA-256 của image bằng sha256sum trên PC.

## 7. Bài kế tiếp

[02-c-app-pi-health](02-c-app-pi-health.md)
