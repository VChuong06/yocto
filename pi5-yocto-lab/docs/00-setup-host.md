# 00 · Chuẩn bị build host 12 GB

## 1. Mục tiêu

Chuẩn bị Ubuntu, swap và workspace để build core-image-minimal cho Pi 5. Toàn bộ lệnh bài này chạy trên **PC, trong Bash**.

## 2. Kiến thức cần hiểu

- BB_NUMBER_THREADS giới hạn số task BitBake chạy đồng thời. PARALLEL_MAKE truyền mức song song cho các bước build có hỗ trợ. Hai task compile có thể cùng gọi nhiều compiler, nên phải chỉnh cả hai.
- DL_DIR giữ source tải về. SSTATE_DIR giữ kết quả task mà BitBake có thể tái sử dụng khi chữ ký phù hợp. Giữ cả hai ngoài build/ để dùng được sau khi tạo build directory khác.
- Swap giúp chịu các đỉnh RAM ngắn. Nếu máy liên tục đổi trang giữa RAM và SSD, giảm song song thường hiệu quả hơn tăng swap.

## 3. Thực hành

### 3.1 Kiểm tra host và cài package

~~~bash
. /etc/os-release
echo "$PRETTY_NAME"
uname -m
nproc
free -h
df -hT "$HOME" /
swapon --show
~~~

Mong đợi Ubuntu 22.04/24.04, x86_64. nproc báo số CPU logic khả dụng. Xem cột Avail của filesystem thực sự chứa workspace.

~~~bash
sudo apt update
sudo apt install build-essential chrpath cpio debianutils diffstat file gawk gcc   git iputils-ping libacl1 liblz4-tool locales python3 python3-git   python3-jinja2 python3-pexpect python3-pip python3-subunit socat   texinfo unzip wget xz-utils zstd bzip2 htop
sudo locale-gen en_US.UTF-8
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
locale charmap
~~~

Mong đợi UTF-8. Danh sách host được kiểm thử thay đổi theo point release, cần kiểm tra lại tại [Yocto System Requirements](https://docs.yoctoproject.org/scarthgap/ref-manual/system-requirements.html) và [Quick Build](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/).

### 3.2 Cấp swap 16 GiB

Nếu swap hiện có đã đạt 16 GiB, giữ cấu hình đó. Đoạn sau tạo thêm một file 16 GiB trên **root filesystem ext4**, từ chối ghi lên đường dẫn có sẵn. Kiểm tra trước để còn đủ chỗ cho build.

~~~bash
findmnt -no FSTYPE -T /
df -h /
swapon --show --bytes
~~~

Khi đã xác nhận đủ chỗ, chạy trên PC:

~~~bash
sudo bash <<'SWAP'
set -eu
p=/swap-yocto-16g
[ "$(findmnt -no FSTYPE -T /)" = ext4 ] || { echo "Cần quy trình swap riêng cho filesystem này"; exit 1; }
[ ! -e "$p" ] && [ ! -L "$p" ] || { echo "Đường dẫn đã tồn tại"; exit 1; }
umask 077
dd if=/dev/zero of="$p" bs=1M count=16384 conv=excl,fsync status=progress
chmod 600 "$p"
mkswap "$p"
swapon "$p"
if ! awk -v p="$p" '$1 == p {found=1} END {exit !found}' /etc/fstab; then
  printf '%s none swap sw 0 0\n' "$p" >> /etc/fstab
fi
SWAP
swapon --show
free -h
df -h "$HOME"
~~~

Mong đợi một swapfile cỡ 16G, bên cạnh các swap cũ. Nếu chỉ có 100 GB trống ban đầu trên cùng ổ, sau khi cấp swap bạn có thể còn dưới mốc 90 GB mà Quick Build khuyến nghị. Khi đó đặt workspace/cache trên ổ Linux rộng hơn hoặc giải phóng dung lượng trước khi build.

### 3.3 Tạo workspace và kiểm tra branch

Giả định repo học tập nằm tại ~/yocto-pi5/pi5-yocto-lab. Hai checkout sau đặt cạnh repo.

~~~bash
mkdir -p ~/yocto-pi5/cache/{downloads,sstate-cache}
cd ~/yocto-pi5
git ls-remote --exit-code --heads https://git.yoctoproject.org/poky refs/heads/scarthgap
git ls-remote --exit-code --heads https://github.com/agherzan/meta-raspberrypi.git refs/heads/scarthgap
~~~

Mỗi lệnh phải in một commit và refs/heads/scarthgap. Clone một lần khi hai thư mục đích còn trống:

~~~bash
git clone --branch scarthgap --single-branch https://git.yoctoproject.org/poky
git clone --branch scarthgap --single-branch https://github.com/agherzan/meta-raspberrypi.git
git -C poky rev-parse HEAD
git -C meta-raspberrypi rev-parse HEAD
test -f meta-raspberrypi/conf/machine/raspberrypi5.conf && echo "Pi 5 machine OK"
~~~

Lưu hai commit vào nhật ký build. Nhánh LTS vẫn nhận cập nhật. Cần kiểm tra lại tại [meta-raspberrypi/scarthgap](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) nếu đổi nhánh.

### 3.4 Tạo cấu hình ban đầu

~~~bash
cd ~/yocto-pi5
source poky/oe-init-build-env build
pwd
~~~

Mong đợi thư mục hiện tại là ~/yocto-pi5/build và đã có conf/local.conf. Thêm khối sau vào cuối file **một lần**, hoặc sửa khối tương ứng nếu đã có.

~~~bitbake
MACHINE = "raspberrypi5"
BB_NUMBER_THREADS = "2"
PARALLEL_MAKE = "-j2"
DL_DIR = "${TOPDIR}/../cache/downloads"
SSTATE_DIR = "${TOPDIR}/../cache/sstate-cache"
~~~

| CPU trên PC, RAM đều 12 GB | BB_NUMBER_THREADS | PARALLEL_MAKE | Cách dùng |
|---|---|---|---|
| 4 core | 2 | -j2 | Điểm bắt đầu |
| 6 core | 2 | -j2 | Giữ RAM trống cho linker |
| 8 core | 2 | -j2 | Thử -j3 sau khi theo dõi một build ổn định |

Nếu recipe lớn gây OOM, giảm xuống 1 và -j1. Khi đổi workspace, kiểm tra lại hai đường dẫn cache. Thay đổi compiler, cấu hình hoặc source có thể khiến một phần sstate hết hiệu lực.

### 3.5 Theo dõi khi sang bài 01

Mở terminal PC thứ hai trong lúc BitBake chạy:

~~~bash
htop
~~~

Nhấn q để thoát. Xem RAM khả dụng, swap và hoạt động đọc/ghi swap:

~~~bash
free -h
vmstat 2 5
df -h ~/yocto-pi5
~~~

Nếu terminal build trông đứng yên, xem CPU, cột si/so trong vmstat và log task trước khi kết luận treo. Kiểm tra bằng chứng OOM:

~~~bash
sudo journalctl -k -b | grep -Ei 'out of memory|oom-kill|killed process'
~~~

Nếu vừa reboot PC, dùng -b -1 khi journal còn giữ boot trước. Khi cần dừng build, nhấn Ctrl+C một lần rồi chờ BitBake dừng. Sửa local.conf, đóng ứng dụng ngốn RAM, xác nhận swap active. Sau khi đã add BSP ở bài 01, resume ở terminal mới bằng:

~~~bash
cd ~/yocto-pi5
source poky/oe-init-build-env build
bitbake core-image-minimal
~~~

BitBake dùng lại các task đã hoàn tất hợp lệ. Giữ nguyên tmp/, downloads/ và sstate-cache/ khi xử lý OOM.

## 4. Checkpoint

- [ ] Ubuntu và locale đúng, biết RAM và dung lượng còn lại sau khi cấp swap.
- [ ] Tổng swap ít nhất 16 GiB và biết cách kiểm tra sau reboot.
- [ ] Hai checkout ở scarthgap, đã lưu commit và tìm thấy raspberrypi5.conf.
- [ ] local.conf có giới hạn song song và cache nằm ngoài build/.
- [ ] Biết kiểm tra OOM và resume đúng build directory.

## 5. Lỗi thường gặp

| Dấu hiệu | Xử lý |
|---|---|
| swapon báo Invalid argument | Kiểm tra loại filesystem và kernel log. Với Btrfs dùng quy trình swapfile của Btrfs. Đoạn lệnh trên dành cho ext4. |
| dd dừng vì hết dung lượng | Kiểm tra df và swapon --show. File tạo dở có thể còn trên đĩa. Xác minh đúng file chưa active trước khi thu hồi chỗ hoặc tạo lại. |
| git ls-remote không in branch | Kiểm tra URL, mạng và branch trên upstream trước khi clone. |
| Compiler báo Killed | Xem kernel journal. Nếu có OOM, giảm cả hai mức song song và chạy lại cùng target. |
| No space left on device dù còn GB | Chạy df -i ~/yocto-pi5 để kiểm tra inode. |

## 6. Bài tập mở rộng

1. Ghi một dòng nhật ký gồm hai commit, CPU logic, RAM, swap và dung lượng trống ban đầu.
2. So sánh swap đã dùng với hoạt động si/so hiện tại. Giải thích vì sao swap đang chứa dữ liệu chưa đủ để kết luận host đang quá tải.

## 7. Bài kế tiếp

[01 · Build và boot core-image-minimal](01-build-and-boot.md)
