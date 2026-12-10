# 02 · Ứng dụng C

## 1. Mục tiêu

Chạy chương trình đọc dữ liệu thật trên PC trước khi cross-compile.

## 2. Kiến thức cần hiểu

/proc/uptime chứa giây kể từ boot. MemAvailable ước lượng lượng RAM có thể cấp cho ứng dụng. Ghi mẫu lên stdout, lỗi lên stderr để systemd thu log.

## 3. Thực hành

**PC**
~~~bash
cd ~/yocto-pi5/pi5-yocto-lab/src/pi-health
make clean
make CFLAGS='-O2 -Wall -Wextra -Werror'
./pi-health 1
~~~
Mong đợi một dòng mỗi giây dạng uptime_s=… mem_available_kib=… . Dừng bằng Ctrl+C.

~~~bash
./pi-health 0
echo "$?"
./pi-health abc
echo "$?"
grep '^MemAvailable:' /proc/meminfo
~~~
Hai mã thoát phải bằng 2. Trường RAM thay đổi giữa các lần đọc. Đọc phần kiểm tra strtol trong pi-health.c và lệnh fflush sau mỗi mẫu.

## 4. Checkpoint

- [ ] Chạy được trên PC.
- [ ] Hai đầu vào sai đều trả mã 2.
- [ ] Giải thích được đơn vị của cả hai giá trị.

## 5. Lỗi thường gặp

Không thấy output ngay khi redirect → kiểm tra fflush. No such file → kiểm tra working directory và kết quả make.

## 6. Bài tập mở rộng

Thử chu kỳ 86401 và 1x. Thu 3 mẫu bằng head.

## 7. Bài kế tiếp

[03-layer-and-recipe](03-layer-and-recipe.md)
