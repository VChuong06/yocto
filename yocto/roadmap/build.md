# Build trên Ubuntu 22.04/24.04

[Roadmap](README.md) · [Lỗi](../troubleshooting/README.md)

## Chuẩn bị

PC Ubuntu x86_64, 12 GB RAM. Từ gốc repo, dùng cùng Bash cho đến khi thêm xong layer. Giữ workspace build tách khỏi checkout Git. Chỉ clone lần đầu khi đích trống.

```bash
repo=$(pwd -P)
test -f "$repo/meta-custom/conf/layer.conf"
sudo apt update
sudo apt install build-essential chrpath cpio debianutils diffstat file gawk gcc git \
  iputils-ping libacl1 liblz4-tool locales python3 python3-git python3-jinja2 \
  python3-pexpect python3-pip python3-subunit socat texinfo unzip wget xz-utils \
  zstd bzip2 htop gcc-aarch64-linux-gnu device-tree-compiler gdb
sudo locale-gen en_US.UTF-8
export LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8
mkdir -p ~/pi5-work
cd ~/pi5-work
df -h . /
free -h
swapon --show
git clone -b scarthgap --single-branch https://git.yoctoproject.org/poky
git clone -b scarthgap --single-branch https://github.com/agherzan/meta-raspberrypi.git
git -C poky log -1 --oneline
git -C meta-raspberrypi log -1 --oneline
test -f meta-raspberrypi/conf/machine/raspberrypi5.conf
grep LAYERSERIES_COMPAT meta-raspberrypi/conf/layer.conf
```

Với 100–150 GB trống, kiểm tra còn ít nhất khoảng 90 GB trên ổ build sau khi cấp swap. Dự trù thêm nếu build SDK. Nếu tổng swap dưới 16 GiB và root là ext4 đủ chỗ, có thể tạo thêm file 16 GiB một lần. Đoạn này dừng nếu đường dẫn đã tồn tại.

```bash
sudo bash <<'SWAP'
set -eu
p=/swap-yocto-16g
test "$(findmnt -n -o FSTYPE /)" = ext4
test ! -e "$p"
test ! -L "$p"
umask 077
dd if=/dev/zero of="$p" bs=1M count=16384 status=progress conv=excl,fsync
chmod 600 "$p"
mkswap "$p"
swapon "$p"
grep -q '^/swap-yocto-16g[[:space:]]' /etc/fstab || printf '%s none swap sw 0 0\n' "$p" >> /etc/fstab
SWAP
free -h
df -h ~/pi5-work
```

## Cấu hình lần đầu

Trên PC trong cùng terminal. Dùng build directory mới. Kiểm tra repo đúng trước khi add-layer. Nếu mở lại shell, đặt lại biến repo bằng đường dẫn tuyệt đối tới repo.

```bash
cd ~/pi5-work
source poky/oe-init-build-env build
bitbake-layers add-layer ../meta-raspberrypi
bitbake-layers add-layer "$repo/meta-custom"
```

Thêm một lần vào cuối ~/pi5-work/build/conf/local.conf. debug-tweaks cho phép đăng nhập root trống, chỉ dùng trong lab cô lập. Khi có layer cũ cùng cung cấp pi-health, dùng build directory mới chỉ bật meta-custom.

```bitbake
MACHINE = "raspberrypi5"
INIT_MANAGER = "systemd"
EXTRA_IMAGE_FEATURES = "debug-tweaks"
IMAGE_INSTALL:append = " util-linux-findmnt"
IMAGE_FSTYPES += "wic.bz2"
BB_NUMBER_THREADS = "2"
PARALLEL_MAKE = "-j2"
DL_DIR = "${TOPDIR}/../cache/downloads"
SSTATE_DIR = "${TOPDIR}/../cache/sstate-cache"
```

## Lệnh BB

Mỗi terminal mới trên PC cần chạy hai dòng đầu. Chọn một target theo bài, các target sau chỉ build khi đến ngày tương ứng.

```bash
cd ~/pi5-work
source poky/oe-init-build-env build
bitbake-layers show-layers
bitbake core-image-minimal
# Ngày 15
bitbake bsp-lab-image
# Ngày 29
bitbake bsp-driver-image
```

Bắt đầu 2 task, -j2 trên PC 4/6/8 core. Khi có OOM, xem kernel journal, hạ xuống 1 và -j1 rồi chạy lại cùng target. Theo dõi bằng htop, free -h, vmstat 2 và df -h. Giữ cache. Hoãn Chromium, LLVM, QtWebEngine, Rust khi chưa cần. Để tiết kiệm đĩa có thể dùng INHERIT += "rm_work" nhưng giữ workdir cần đọc ở ngày 25–26.

## Ghi thẻ

**PC** tại ~/pi5-work/build. Chọn symlink đúng tên image từ lệnh đầu. Dùng một file .wic mới.

```bash
ls -lh tmp/deploy/images/raspberrypi5/*.wic.bz2
read -rp 'Đường dẫn .wic.bz2 cần giải nén: ' image
test -s "$image" && bzcat "$image" > "$HOME/pi5-work/lab.wic"
lsblk -o NAME,SIZE,MODEL,TRAN,MOUNTPOINTS
```

Sau khi giải nén thành công, mở Raspberry Pi Imager → Use custom → lab.wic. Xác nhận model và dung lượng của **thẻ thử nghiệm** vì thao tác ghi xóa nội dung thẻ. Đợi verify, tháo thẻ, nối màn hình, bàn phím, cấp nguồn. Đăng nhập root qua console. [Imager](https://www.raspberrypi.com/documentation/computers/imager.html)

## Kiểm tra U-Boot và BSP theo revision

U-Boot trên Pi 5 và lựa chọn provider **cần kiểm tra lại với phiên bản [Scarthgap]**. Chạy trên PC trong terminal BB:

```bash
git -C ../meta-raspberrypi rev-parse HEAD
cat ../meta-raspberrypi/conf/machine/raspberrypi5.conf
git -C ../meta-raspberrypi grep -in 'u-boot' -- conf/machine
bitbake-layers show-recipes 'u-boot*'
bitbake -e bsp-lab-image | grep -E '^(MACHINE|UBOOT_MACHINE|UBOOT_CONFIG|KERNEL_IMAGETYPE|IMAGE_BOOT_FILES)='
```

Đọc include mà machine sử dụng. Đối chiếu revision recipe với danh sách defconfig và support board của chính revision U-Boot đó. Xác nhận bằng boot log khi có build chạy thật. Nếu còn thiếu bằng chứng, giữ firmware boot trực tiếp cho lộ trình chính và ghi trạng thái chưa xác minh.

[Quick Build](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [BSP](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) · [U-Boot](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html)
