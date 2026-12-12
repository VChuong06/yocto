#!/usr/bin/env bash
# Self-contained starter for Ubuntu 22.04/24.04. Existing files are preserved.
set -euo pipefail
if (( $# > 1 )); then echo 'Usage: bash create-yocto.sh [destination]' >&2; exit 2; fi
dest=${1:-yocto}
mkdir -p -- "$dest"
dest=$(cd -- "$dest" && pwd -P)
[[ "$dest" != / ]] || exit 2
conflicts=""
added=0
kept=0
ensure_dir() {
    local current="$dest" part
    local -a parts
    IFS=/ read -ra parts <<< "$1"
    for part in "${parts[@]}"; do
        current="$current/$part"
        if [[ -L "$current" ]]; then
            echo "Từ chối thư mục symlink: $current" >&2
            exit 1
        fi
        mkdir -p -- "$current"
    done
}
write_file() {
    local name="$1" file="$dest/$1" tmp
    tmp=$(mktemp "$dest/.scaffold.XXXXXXXX")
    cat > "$tmp"
    if [[ $name == *.sh ]]; then chmod 755 "$tmp"; else chmod 644 "$tmp"; fi
    if ln -T -- "$tmp" "$file" 2>/dev/null; then
        ((added+=1))
    elif [[ -f "$file" && ! -L "$file" ]] && cmp -s "$tmp" "$file"; then
        ((kept+=1))
    elif [[ -e "$file" || -L "$file" ]]; then
        if [[ -z "$conflicts" ]]; then conflicts=$(mktemp -d); fi
        mkdir -p "$conflicts/$(dirname "$name")"
        cp -p "$tmp" "$conflicts/$name"
        echo "Giữ file hiện tại: $name"
    else
        rm -f "$tmp"
        echo "Lỗi tạo $file. Hãy dùng filesystem Linux hỗ trợ hard link." >&2
        exit 1
    fi
    rm -f "$tmp"
}
ensure_dir '.github'
ensure_dir '.github/ISSUE_TEMPLATE'
ensure_dir '.github/workflows'
ensure_dir '01-embedded-linux'
ensure_dir '01-embedded-linux/day-01'
ensure_dir '01-embedded-linux/day-01/logs'
ensure_dir '01-embedded-linux/day-01/source'
ensure_dir '01-embedded-linux/day-02'
ensure_dir '01-embedded-linux/day-02/logs'
ensure_dir '01-embedded-linux/day-02/source'
ensure_dir '01-embedded-linux/day-03'
ensure_dir '01-embedded-linux/day-03/logs'
ensure_dir '01-embedded-linux/day-03/source'
ensure_dir '01-embedded-linux/day-04'
ensure_dir '01-embedded-linux/day-04/logs'
ensure_dir '01-embedded-linux/day-04/source'
ensure_dir '01-embedded-linux/day-05'
ensure_dir '01-embedded-linux/day-05/logs'
ensure_dir '01-embedded-linux/day-05/source'
ensure_dir '02-yocto-fundamentals'
ensure_dir '02-yocto-fundamentals/day-06'
ensure_dir '02-yocto-fundamentals/day-06/logs'
ensure_dir '02-yocto-fundamentals/day-06/source'
ensure_dir '02-yocto-fundamentals/day-07'
ensure_dir '02-yocto-fundamentals/day-07/logs'
ensure_dir '02-yocto-fundamentals/day-07/source'
ensure_dir '02-yocto-fundamentals/day-08'
ensure_dir '02-yocto-fundamentals/day-08/logs'
ensure_dir '02-yocto-fundamentals/day-08/source'
ensure_dir '02-yocto-fundamentals/day-09'
ensure_dir '02-yocto-fundamentals/day-09/logs'
ensure_dir '02-yocto-fundamentals/day-09/source'
ensure_dir '02-yocto-fundamentals/day-10'
ensure_dir '02-yocto-fundamentals/day-10/logs'
ensure_dir '02-yocto-fundamentals/day-10/source'
ensure_dir '02-yocto-fundamentals/day-11'
ensure_dir '02-yocto-fundamentals/day-11/logs'
ensure_dir '02-yocto-fundamentals/day-11/source'
ensure_dir '02-yocto-fundamentals/day-12'
ensure_dir '02-yocto-fundamentals/day-12/logs'
ensure_dir '02-yocto-fundamentals/day-12/source'
ensure_dir '03-advanced-yocto'
ensure_dir '03-advanced-yocto/day-13'
ensure_dir '03-advanced-yocto/day-13/logs'
ensure_dir '03-advanced-yocto/day-13/source'
ensure_dir '03-advanced-yocto/day-14'
ensure_dir '03-advanced-yocto/day-14/logs'
ensure_dir '03-advanced-yocto/day-14/source'
ensure_dir '03-advanced-yocto/day-15'
ensure_dir '03-advanced-yocto/day-15/logs'
ensure_dir '03-advanced-yocto/day-15/source'
ensure_dir '03-advanced-yocto/day-16'
ensure_dir '03-advanced-yocto/day-16/logs'
ensure_dir '03-advanced-yocto/day-16/source'
ensure_dir '03-advanced-yocto/day-17'
ensure_dir '03-advanced-yocto/day-17/logs'
ensure_dir '03-advanced-yocto/day-17/source'
ensure_dir '03-advanced-yocto/day-18'
ensure_dir '03-advanced-yocto/day-18/logs'
ensure_dir '03-advanced-yocto/day-18/source'
ensure_dir '04-bootloader'
ensure_dir '04-bootloader/day-19'
ensure_dir '04-bootloader/day-19/logs'
ensure_dir '04-bootloader/day-19/source'
ensure_dir '04-bootloader/day-20'
ensure_dir '04-bootloader/day-20/logs'
ensure_dir '04-bootloader/day-20/source'
ensure_dir '04-bootloader/day-21'
ensure_dir '04-bootloader/day-21/logs'
ensure_dir '04-bootloader/day-21/source'
ensure_dir '04-bootloader/day-22'
ensure_dir '04-bootloader/day-22/logs'
ensure_dir '04-bootloader/day-22/source'
ensure_dir '04-bootloader/day-23'
ensure_dir '04-bootloader/day-23/logs'
ensure_dir '04-bootloader/day-23/source'
ensure_dir '05-linux-kernel'
ensure_dir '05-linux-kernel/day-24'
ensure_dir '05-linux-kernel/day-24/logs'
ensure_dir '05-linux-kernel/day-24/source'
ensure_dir '05-linux-kernel/day-25'
ensure_dir '05-linux-kernel/day-25/logs'
ensure_dir '05-linux-kernel/day-25/source'
ensure_dir '05-linux-kernel/day-26'
ensure_dir '05-linux-kernel/day-26/logs'
ensure_dir '05-linux-kernel/day-26/source'
ensure_dir '05-linux-kernel/day-27'
ensure_dir '05-linux-kernel/day-27/logs'
ensure_dir '05-linux-kernel/day-27/source'
ensure_dir '05-linux-kernel/day-28'
ensure_dir '05-linux-kernel/day-28/logs'
ensure_dir '05-linux-kernel/day-28/source'
ensure_dir '05-linux-kernel/day-29'
ensure_dir '05-linux-kernel/day-29/logs'
ensure_dir '05-linux-kernel/day-29/source'
ensure_dir '06-device-tree'
ensure_dir '06-device-tree/day-30'
ensure_dir '06-device-tree/day-30/logs'
ensure_dir '06-device-tree/day-30/source'
ensure_dir '06-device-tree/day-31'
ensure_dir '06-device-tree/day-31/logs'
ensure_dir '06-device-tree/day-31/source'
ensure_dir '07-device-drivers'
ensure_dir '07-device-drivers/day-32'
ensure_dir '07-device-drivers/day-32/logs'
ensure_dir '07-device-drivers/day-32/source'
ensure_dir '07-device-drivers/day-33'
ensure_dir '07-device-drivers/day-33/logs'
ensure_dir '07-device-drivers/day-33/source'
ensure_dir '07-device-drivers/day-34'
ensure_dir '07-device-drivers/day-34/logs'
ensure_dir '07-device-drivers/day-34/source'
ensure_dir '07-device-drivers/day-35'
ensure_dir '07-device-drivers/day-35/logs'
ensure_dir '07-device-drivers/day-35/source'
ensure_dir '07-device-drivers/day-36'
ensure_dir '07-device-drivers/day-36/logs'
ensure_dir '07-device-drivers/day-36/source'
ensure_dir '08-debugging'
ensure_dir '08-debugging/day-37'
ensure_dir '08-debugging/day-37/logs'
ensure_dir '08-debugging/day-37/source'
ensure_dir '08-debugging/day-38'
ensure_dir '08-debugging/day-38/logs'
ensure_dir '08-debugging/day-38/source'
ensure_dir '08-debugging/day-39'
ensure_dir '08-debugging/day-39/logs'
ensure_dir '08-debugging/day-39/source'
ensure_dir '08-debugging/day-40'
ensure_dir '08-debugging/day-40/logs'
ensure_dir '08-debugging/day-40/source'
ensure_dir '09-ab-update'
ensure_dir '09-ab-update/day-41'
ensure_dir '09-ab-update/day-41/logs'
ensure_dir '09-ab-update/day-41/source'
ensure_dir '09-ab-update/day-42'
ensure_dir '09-ab-update/day-42/logs'
ensure_dir '09-ab-update/day-42/source'
ensure_dir '09-ab-update/day-43'
ensure_dir '09-ab-update/day-43/logs'
ensure_dir '09-ab-update/day-43/source'
ensure_dir '09-ab-update/day-44'
ensure_dir '09-ab-update/day-44/logs'
ensure_dir '09-ab-update/day-44/source'
ensure_dir '09-ab-update/day-45'
ensure_dir '09-ab-update/day-45/logs'
ensure_dir '09-ab-update/day-45/source'
ensure_dir 'applications'
ensure_dir 'benchmarks'
ensure_dir 'cheatsheets'
ensure_dir 'device-tree-overlays'
ensure_dir 'diagrams'
ensure_dir 'images'
ensure_dir 'kernel-modules'
ensure_dir 'kernel-modules/pi-hello'
ensure_dir 'kernel-modules/pi-lab'
ensure_dir 'keywords'
ensure_dir 'meta-custom'
ensure_dir 'meta-custom/conf'
ensure_dir 'meta-custom/recipes-apps/pi-health'
ensure_dir 'meta-custom/recipes-apps/pi-health/files'
ensure_dir 'meta-custom/recipes-core/images'
ensure_dir 'meta-custom/recipes-kernel/pi-hello'
ensure_dir 'meta-custom/recipes-kernel/pi-lab'
ensure_dir 'roadmap'
ensure_dir 'scripts'
ensure_dir 'templates/day-XX'
ensure_dir 'templates/day-XX/logs'
ensure_dir 'templates/day-XX/source'
ensure_dir 'troubleshooting'
write_file '.github/ISSUE_TEMPLATE/bug.md' <<'EOF'
---
name: "Báo lỗi"
about: "Báo lỗi trong lộ trình Embedded Linux"
title: "[bug] "
---

## Môi trường, image, SHA và ngày học

…

## Các bước tối thiểu để tái hiện

…

## Mong đợi và thực tế

…

## Log đã lọc và cách đã thử

…
EOF
write_file '.github/ISSUE_TEMPLATE/daily-log.md' <<'EOF'
---
name: "Nhật ký ngày"
about: "Nhật ký ngày trong lộ trình Embedded Linux"
title: "[daily-log] "
---

## Ngày và mục tiêu

…

## Phút học và thời gian chờ build

…

## Kết quả và link commit

…

## Lỗi, hướng xử lý

…

## Tự đánh giá 1–5 và việc ngày mai

…
EOF
write_file '.github/ISSUE_TEMPLATE/question.md' <<'EOF'
---
name: "Câu hỏi"
about: "Câu hỏi trong lộ trình Embedded Linux"
title: "[question] "
---

## Bài và mục tiêu

…

## Cách mình đang hiểu

…

## Lệnh đã thử và bằng chứng

…

## Điểm muốn làm rõ

…
EOF
write_file '.github/pull_request_template.md' <<'EOF'
## Ngày và mục tiêu

Liên kết issue hoặc bài học, ghi lý do thay đổi.

## Cách kiểm chứng

Ghi lệnh, môi trường PC/Pi, output và phần chưa thử.

- [ ] Chạy python3 scripts/check-links.py
- [ ] Cập nhật nhật ký và badge nếu hoàn thành ngày
- [ ] Kiểm tra diff, bỏ secret, binary và log riêng tư
EOF
write_file '.github/workflows/markdown-links.yml' <<'EOF'
name: Markdown links
on:
  push:
  pull_request:
  workflow_dispatch:
permissions:
  contents: read
jobs:
  links:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          persist-credentials: false
      - name: Check relative Markdown paths
        run: python3 scripts/check-links.py
EOF
write_file '.gitignore' <<'EOF'
build/
tmp/
downloads/
sstate-cache/
*.wic*
*.ext4
*.o
*.ko
*.dtbo
*.key
*.pem
__pycache__/
/applications/pi-health
/applications/read-device
EOF
write_file '01-embedded-linux/README.md' <<'EOF'
# Embedded Linux · ngày 01–05

[Trang chủ](../README.md) · [Từ khóa](../keywords/01-embedded-linux.md) · [Hướng dẫn build](../roadmap/build.md)

## Mục tiêu

Đo trạng thái hệ thống và triển khai một chương trình C có thể quan sát qua journal.

```mermaid
flowchart TD
    n0["procfs"] --> n1["Ứng dụng C"] --> n2["stdout"] --> n3["journal"]
```

## Kiến thức

- [ ] ARM64 và ABI
- [ ] procfs và sysfs
- [ ] file descriptor
- [ ] ELF, linker
- [ ] systemd unit

## Bài thực hành

- [01 · Kiểm kê hệ thống](day-01/README.md) — Ghi lại CPU architecture, kernel và distro. Dự đoán kết quả trên Pi.
- [02 · Filesystem và mount](day-02/README.md) — Tìm phân vùng chứa / và so với /proc, /sys.
- [03 · System call và lỗi](day-03/README.md) — Đọc ứng dụng mẫu, chạy chu kỳ một giây rồi ép lỗi đầu vào.
- [04 · ELF và cross-compilation](day-04/README.md) — Build hai binary khác tên và so Machine trong ELF header. Nếu thiếu, trên PC chạy sudo apt install gcc-aarch64-linux-gnu trước.
- [05 · Service và journal](day-05/README.md) — Chạy ba mẫu bằng transient unit trên PC systemd. Phần tự bật lúc boot kiểm chứng ở ngày 15.

## Sản phẩm

Log có ba mẫu, một lần nhập sai và trạng thái transient unit.

## Definition of Done

- [ ] Xác định ba mẫu và trạng thái kết thúc trong journal.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html)
EOF
write_file '01-embedded-linux/day-01/README.md' <<'EOF'
# Ngày 01 · Kiểm kê hệ thống

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 02](../../01-embedded-linux/day-02/README.md)

## Mục tiêu

Lưu được ba thông tin và dự đoán aarch64 trên Pi.

## Kiến thức

uname cho biết kernel đang chạy, còn os-release mô tả user space. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Lưu được ba thông tin và dự đoán aarch64 trên Pi.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Ghi lại CPU architecture, kernel và distro. Dự đoán kết quả trên Pi.

```bash
uname -m
uname -r
cat /etc/os-release
```

**Kết quả mong đợi**  
Lưu được ba thông tin và dự đoán aarch64 trên Pi.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao hai máy chạy cùng distro có thể cần hai binary?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '01-embedded-linux/day-01/logs/.gitkeep' </dev/null
write_file '01-embedded-linux/day-01/notes.md' <<'EOF'
# Nhật ký ngày 01

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Vì sao hai máy chạy cùng distro có thể cần hai binary?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 01](README.md)
EOF
write_file '01-embedded-linux/day-01/practice.md' <<'EOF'
# Thực hành · Kiểm kê hệ thống

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Ghi lại CPU architecture, kernel và distro. Dự đoán kết quả trên Pi.

```bash
uname -m
uname -r
cat /etc/os-release
```

**Kết quả mong đợi**  
Lưu được ba thông tin và dự đoán aarch64 trên Pi.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Lưu được ba thông tin và dự đoán aarch64 trên Pi. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '01-embedded-linux/day-01/source/.gitkeep' </dev/null
write_file '01-embedded-linux/day-01/theory.md' <<'EOF'
# Kiểm kê hệ thống · Lý thuyết

uname cho biết kernel đang chạy, còn os-release mô tả user space.

## Từ cơ chế đến quan sát

Lưu được ba thông tin và dự đoán aarch64 trên Pi. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Vì sao hai máy chạy cùng distro có thể cần hai binary?

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html) · [Thực hành](practice.md)
EOF
write_file '01-embedded-linux/day-01/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Kiểm kê hệ thống

Tín hiệu cần kiểm tra trước tiên — Lưu được ba thông tin và dự đoán aarch64 trên Pi.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '01-embedded-linux/day-02/README.md' <<'EOF'
# Ngày 02 · Filesystem và mount

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 03](../../01-embedded-linux/day-03/README.md)

## Mục tiêu

Xác định nguồn của / và hai filesystem ảo.

## Kiến thức

Một đường dẫn có thể là mountpoint của filesystem khác. procfs phản ánh trạng thái kernel. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Xác định nguồn của / và hai filesystem ảo.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Tìm phân vùng chứa / và so với /proc, /sys.

```bash
findmnt -T /
findmnt -T /proc
findmnt -T /sys
```

**Kết quả mong đợi**  
Xác định nguồn của / và hai filesystem ảo.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao /proc/uptime đổi dù bạn không ghi file?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '01-embedded-linux/day-02/logs/.gitkeep' </dev/null
write_file '01-embedded-linux/day-02/notes.md' <<'EOF'
# Nhật ký ngày 02

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Vì sao /proc/uptime đổi dù bạn không ghi file?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 02](README.md)
EOF
write_file '01-embedded-linux/day-02/practice.md' <<'EOF'
# Thực hành · Filesystem và mount

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Tìm phân vùng chứa / và so với /proc, /sys.

```bash
findmnt -T /
findmnt -T /proc
findmnt -T /sys
```

**Kết quả mong đợi**  
Xác định nguồn của / và hai filesystem ảo.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Xác định nguồn của / và hai filesystem ảo. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '01-embedded-linux/day-02/source/.gitkeep' </dev/null
write_file '01-embedded-linux/day-02/theory.md' <<'EOF'
# Filesystem và mount · Lý thuyết

Một đường dẫn có thể là mountpoint của filesystem khác. procfs phản ánh trạng thái kernel.

## Từ cơ chế đến quan sát

Xác định nguồn của / và hai filesystem ảo. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Vì sao /proc/uptime đổi dù bạn không ghi file?

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html) · [Thực hành](practice.md)
EOF
write_file '01-embedded-linux/day-02/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Filesystem và mount

Tín hiệu cần kiểm tra trước tiên — Xác định nguồn của / và hai filesystem ảo.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '01-embedded-linux/day-03/README.md' <<'EOF'
# Ngày 03 · System call và lỗi

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 04](../../01-embedded-linux/day-04/README.md)

## Mục tiêu

Có ba mẫu và mã lỗi 2 cho chu kỳ 0.

## Kiến thức

fopen và fscanf có thể thất bại ở các bước khác nhau. Tách stderr giúp giữ định dạng dữ liệu. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có ba mẫu và mã lỗi 2 cho chu kỳ 0.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Đọc ứng dụng mẫu, chạy chu kỳ một giây rồi ép lỗi đầu vào.

```bash
make -C applications
applications/pi-health 1 3
applications/pi-health 0 1 || echo "exit=$?"
```

**Kết quả mong đợi**  
Có ba mẫu và mã lỗi 2 cho chu kỳ 0.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao log cần fflush khi chạy dưới systemd?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '01-embedded-linux/day-03/logs/.gitkeep' </dev/null
write_file '01-embedded-linux/day-03/notes.md' <<'EOF'
# Nhật ký ngày 03

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Vì sao log cần fflush khi chạy dưới systemd?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 03](README.md)
EOF
write_file '01-embedded-linux/day-03/practice.md' <<'EOF'
# Thực hành · System call và lỗi

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Đọc ứng dụng mẫu, chạy chu kỳ một giây rồi ép lỗi đầu vào.

```bash
make -C applications
applications/pi-health 1 3
applications/pi-health 0 1 || echo "exit=$?"
```

**Kết quả mong đợi**  
Có ba mẫu và mã lỗi 2 cho chu kỳ 0.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có ba mẫu và mã lỗi 2 cho chu kỳ 0. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '01-embedded-linux/day-03/source/.gitkeep' </dev/null
write_file '01-embedded-linux/day-03/theory.md' <<'EOF'
# System call và lỗi · Lý thuyết

fopen và fscanf có thể thất bại ở các bước khác nhau. Tách stderr giúp giữ định dạng dữ liệu.

## Từ cơ chế đến quan sát

Có ba mẫu và mã lỗi 2 cho chu kỳ 0. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Vì sao log cần fflush khi chạy dưới systemd?

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html) · [Thực hành](practice.md)
EOF
write_file '01-embedded-linux/day-03/troubleshooting.md' <<'EOF'
# Điều tra lỗi · System call và lỗi

Tín hiệu cần kiểm tra trước tiên — Có ba mẫu và mã lỗi 2 cho chu kỳ 0.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '01-embedded-linux/day-04/README.md' <<'EOF'
# Ngày 04 · ELF và cross-compilation

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 05](../../01-embedded-linux/day-05/README.md)

## Mục tiêu

Ghi được x86-64 và AArch64 trên PC x86_64.

## Kiến thức

Compiler host tạo ELF cho host. Cross-compiler còn cần header và thư viện đúng ABI. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi được x86-64 và AArch64 trên PC x86_64.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Build hai binary khác tên và so Machine trong ELF header. Nếu thiếu, trên PC chạy sudo apt install gcc-aarch64-linux-gnu trước.

```bash
make -C applications
aarch64-linux-gnu-gcc -O2 applications/pi-health.c -o /tmp/pi-health-arm64
readelf -h applications/pi-health /tmp/pi-health-arm64 | grep Machine
```

**Kết quả mong đợi**  
Ghi được x86-64 và AArch64 trên PC x86_64.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Tại sao binary AArch64 có thể báo thiếu loader trên Pi?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '01-embedded-linux/day-04/logs/.gitkeep' </dev/null
write_file '01-embedded-linux/day-04/notes.md' <<'EOF'
# Nhật ký ngày 04

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Tại sao binary AArch64 có thể báo thiếu loader trên Pi?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 04](README.md)
EOF
write_file '01-embedded-linux/day-04/practice.md' <<'EOF'
# Thực hành · ELF và cross-compilation

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Build hai binary khác tên và so Machine trong ELF header. Nếu thiếu, trên PC chạy sudo apt install gcc-aarch64-linux-gnu trước.

```bash
make -C applications
aarch64-linux-gnu-gcc -O2 applications/pi-health.c -o /tmp/pi-health-arm64
readelf -h applications/pi-health /tmp/pi-health-arm64 | grep Machine
```

**Kết quả mong đợi**  
Ghi được x86-64 và AArch64 trên PC x86_64.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi được x86-64 và AArch64 trên PC x86_64. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '01-embedded-linux/day-04/source/.gitkeep' </dev/null
write_file '01-embedded-linux/day-04/theory.md' <<'EOF'
# ELF và cross-compilation · Lý thuyết

Compiler host tạo ELF cho host. Cross-compiler còn cần header và thư viện đúng ABI.

## Từ cơ chế đến quan sát

Ghi được x86-64 và AArch64 trên PC x86_64. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Tại sao binary AArch64 có thể báo thiếu loader trên Pi?

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html) · [Thực hành](practice.md)
EOF
write_file '01-embedded-linux/day-04/troubleshooting.md' <<'EOF'
# Điều tra lỗi · ELF và cross-compilation

Tín hiệu cần kiểm tra trước tiên — Ghi được x86-64 và AArch64 trên PC x86_64.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '01-embedded-linux/day-05/README.md' <<'EOF'
# Ngày 05 · Service và journal

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 06](../../02-yocto-fundamentals/day-06/README.md)

## Mục tiêu

Xác định ba mẫu và trạng thái kết thúc trong journal.

## Kiến thức

systemd thu stdout và quản lý vòng đời ứng dụng. Transient unit phù hợp để thử lệnh. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Xác định ba mẫu và trạng thái kết thúc trong journal.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Chạy ba mẫu bằng transient unit trên PC systemd. Phần tự bật lúc boot kiểm chứng ở ngày 15.

```bash
make -C applications
unit="lab-$(date +%s)"
sudo systemd-run --unit="$unit" --wait "$PWD/applications/pi-health" 1 3
sudo journalctl -u "$unit" -n 10 --no-pager
```

**Kết quả mong đợi**  
Xác định ba mẫu và trạng thái kết thúc trong journal.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Khác nhau giữa start và enable?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '01-embedded-linux/day-05/logs/.gitkeep' </dev/null
write_file '01-embedded-linux/day-05/notes.md' <<'EOF'
# Nhật ký ngày 05

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Khác nhau giữa start và enable?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 05](README.md)
EOF
write_file '01-embedded-linux/day-05/practice.md' <<'EOF'
# Thực hành · Service và journal

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Chạy ba mẫu bằng transient unit trên PC systemd. Phần tự bật lúc boot kiểm chứng ở ngày 15.

```bash
make -C applications
unit="lab-$(date +%s)"
sudo systemd-run --unit="$unit" --wait "$PWD/applications/pi-health" 1 3
sudo journalctl -u "$unit" -n 10 --no-pager
```

**Kết quả mong đợi**  
Xác định ba mẫu và trạng thái kết thúc trong journal.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Xác định ba mẫu và trạng thái kết thúc trong journal. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '01-embedded-linux/day-05/source/.gitkeep' </dev/null
write_file '01-embedded-linux/day-05/theory.md' <<'EOF'
# Service và journal · Lý thuyết

systemd thu stdout và quản lý vòng đời ứng dụng. Transient unit phù hợp để thử lệnh.

## Từ cơ chế đến quan sát

Xác định ba mẫu và trạng thái kết thúc trong journal. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Khác nhau giữa start và enable?

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html) · [Thực hành](practice.md)
EOF
write_file '01-embedded-linux/day-05/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Service và journal

Tín hiệu cần kiểm tra trước tiên — Xác định ba mẫu và trạng thái kết thúc trong journal.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '02-yocto-fundamentals/README.md' <<'EOF'
# Yocto Fundamentals · ngày 06–12

[Trang chủ](../README.md) · [Từ khóa](../keywords/02-yocto-fundamentals.md) · [Hướng dẫn build](../roadmap/build.md)

## Mục tiêu

Từ checkout Scarthgap tạo image boot được và hiểu đường đi từ recipe đến package.

```mermaid
flowchart TD
    n0["Layer"] --> n1["BitBake"] --> n2["Task"] --> n3["Package"] --> n4["Image"]
```

## Kiến thức

- [ ] Poky, OE-Core
- [ ] BSP, MACHINE
- [ ] task và signature
- [ ] override
- [ ] staging D

## Bài thực hành

- [06 · Chọn BSP và chuẩn bị host](day-06/README.md) — Làm mục Chuẩn bị trong hướng dẫn build. Lưu SHA và kiểm tra RAM, swap, disk.
- [07 · Build đầu tiên](day-07/README.md) — Hoàn tất cấu hình theo hướng dẫn build, chạy lệnh và quan sát terminal khác. Nếu build kéo dài, ghi task cuối.
- [08 · Deploy và boot](day-08/README.md) — Làm mục Ghi thẻ trong hướng dẫn build. Đăng nhập console Pi rồi đối chiếu ngày 01.
- [09 · BitBake task](day-09/README.md) — Xem task của BusyBox và yêu cầu BitBake chạy đến compile.
- [10 · Biến và override](day-10/README.md) — Đọc giá trị đã expand và truy nguồn một phép gán trong bitbake -e.
- [11 · Layer discovery](day-11/README.md) — Đọc meta-custom/conf/layer.conf và kiểm tra provider của app.
- [12 · Recipe ứng dụng](day-12/README.md) — Đọc recipe pi-health rồi đối chiếu từng lệnh install với pkgdata.

## Sản phẩm

Commit của hai upstream, manifest image, log aarch64 và file trong package.

## Definition of Done

- [ ] Tìm thấy /usr/bin/pi-health và service unit.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)
EOF
write_file '02-yocto-fundamentals/day-06/README.md' <<'EOF'
# Ngày 06 · Chọn BSP và chuẩn bị host

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 07](../../02-yocto-fundamentals/day-07/README.md)

## Mục tiêu

Có hai SHA và file raspberrypi5.conf. Đã kiểm tra giới hạn RAM.

## Kiến thức

MACHINE chọn metadata board. Branch tương thích giúp tránh lỗi khi parse. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có hai SHA và file raspberrypi5.conf. Đã kiểm tra giới hạn RAM.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Làm mục Chuẩn bị trong hướng dẫn build. Lưu SHA và kiểm tra RAM, swap, disk.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
free -h
swapon --show
df -h "$HOME"
git -C ~/pi5-work/poky rev-parse HEAD
git -C ~/pi5-work/meta-raspberrypi rev-parse HEAD
```

**Kết quả mong đợi**  
Có hai SHA và file raspberrypi5.conf. Đã kiểm tra giới hạn RAM.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Một branch có cố định được source theo thời gian không?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '02-yocto-fundamentals/day-06/logs/.gitkeep' </dev/null
write_file '02-yocto-fundamentals/day-06/notes.md' <<'EOF'
# Nhật ký ngày 06

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Một branch có cố định được source theo thời gian không?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 06](README.md)
EOF
write_file '02-yocto-fundamentals/day-06/practice.md' <<'EOF'
# Thực hành · Chọn BSP và chuẩn bị host

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Làm mục Chuẩn bị trong hướng dẫn build. Lưu SHA và kiểm tra RAM, swap, disk.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
free -h
swapon --show
df -h "$HOME"
git -C ~/pi5-work/poky rev-parse HEAD
git -C ~/pi5-work/meta-raspberrypi rev-parse HEAD
```

**Kết quả mong đợi**  
Có hai SHA và file raspberrypi5.conf. Đã kiểm tra giới hạn RAM.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có hai SHA và file raspberrypi5.conf. Đã kiểm tra giới hạn RAM. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '02-yocto-fundamentals/day-06/source/.gitkeep' </dev/null
write_file '02-yocto-fundamentals/day-06/theory.md' <<'EOF'
# Chọn BSP và chuẩn bị host · Lý thuyết

MACHINE chọn metadata board. Branch tương thích giúp tránh lỗi khi parse.

## Từ cơ chế đến quan sát

Có hai SHA và file raspberrypi5.conf. Đã kiểm tra giới hạn RAM. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Một branch có cố định được source theo thời gian không?

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) · [Thực hành](practice.md)
EOF
write_file '02-yocto-fundamentals/day-06/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Chọn BSP và chuẩn bị host

Tín hiệu cần kiểm tra trước tiên — Có hai SHA và file raspberrypi5.conf. Đã kiểm tra giới hạn RAM.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '02-yocto-fundamentals/day-07/README.md' <<'EOF'
# Ngày 07 · Build đầu tiên

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 08](../../02-yocto-fundamentals/day-08/README.md)

## Mục tiêu

Task Summary kết thúc thành công hoặc ghi rõ task lỗi và đánh dấu đang học.

## Kiến thức

BitBake lập graph dependency, scheduler phân phối task rồi dùng sstate nếu signature phù hợp. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Task Summary kết thúc thành công hoặc ghi rõ task lỗi và đánh dấu đang học.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Hoàn tất cấu hình theo hướng dẫn build, chạy lệnh và quan sát terminal khác. Nếu build kéo dài, ghi task cuối.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-layers
bitbake core-image-minimal
```

**Kết quả mong đợi**  
Task Summary kết thúc thành công hoặc ghi rõ task lỗi và đánh dấu đang học.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- BB_NUMBER_THREADS và PARALLEL_MAKE giới hạn hai thứ gì?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '02-yocto-fundamentals/day-07/logs/.gitkeep' </dev/null
write_file '02-yocto-fundamentals/day-07/notes.md' <<'EOF'
# Nhật ký ngày 07

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- BB_NUMBER_THREADS và PARALLEL_MAKE giới hạn hai thứ gì?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 07](README.md)
EOF
write_file '02-yocto-fundamentals/day-07/practice.md' <<'EOF'
# Thực hành · Build đầu tiên

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Hoàn tất cấu hình theo hướng dẫn build, chạy lệnh và quan sát terminal khác. Nếu build kéo dài, ghi task cuối.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-layers
bitbake core-image-minimal
```

**Kết quả mong đợi**  
Task Summary kết thúc thành công hoặc ghi rõ task lỗi và đánh dấu đang học.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Task Summary kết thúc thành công hoặc ghi rõ task lỗi và đánh dấu đang học. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '02-yocto-fundamentals/day-07/source/.gitkeep' </dev/null
write_file '02-yocto-fundamentals/day-07/theory.md' <<'EOF'
# Build đầu tiên · Lý thuyết

BitBake lập graph dependency, scheduler phân phối task rồi dùng sstate nếu signature phù hợp.

## Từ cơ chế đến quan sát

Task Summary kết thúc thành công hoặc ghi rõ task lỗi và đánh dấu đang học. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
BB_NUMBER_THREADS và PARALLEL_MAKE giới hạn hai thứ gì?

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) · [Thực hành](practice.md)
EOF
write_file '02-yocto-fundamentals/day-07/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Build đầu tiên

Tín hiệu cần kiểm tra trước tiên — Task Summary kết thúc thành công hoặc ghi rõ task lỗi và đánh dấu đang học.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '02-yocto-fundamentals/day-08/README.md' <<'EOF'
# Ngày 08 · Deploy và boot

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 09](../../02-yocto-fundamentals/day-09/README.md)

## Mục tiêu

aarch64 và xác định được source của root filesystem.

## Kiến thức

File Wic chứa phân vùng. File kernel riêng chưa đủ để ghi toàn bộ thẻ. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] aarch64 và xác định được source của root filesystem.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Làm mục Ghi thẻ trong hướng dẫn build. Đăng nhập console Pi rồi đối chiếu ngày 01.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
uname -m
findmnt /
cat /etc/os-release
```

**Kết quả mong đợi**  
aarch64 và xác định được source của root filesystem.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Phân vùng boot khác phân vùng root ở đâu?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '02-yocto-fundamentals/day-08/logs/.gitkeep' </dev/null
write_file '02-yocto-fundamentals/day-08/notes.md' <<'EOF'
# Nhật ký ngày 08

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Phân vùng boot khác phân vùng root ở đâu?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 08](README.md)
EOF
write_file '02-yocto-fundamentals/day-08/practice.md' <<'EOF'
# Thực hành · Deploy và boot

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Làm mục Ghi thẻ trong hướng dẫn build. Đăng nhập console Pi rồi đối chiếu ngày 01.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
uname -m
findmnt /
cat /etc/os-release
```

**Kết quả mong đợi**  
aarch64 và xác định được source của root filesystem.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | aarch64 và xác định được source của root filesystem. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '02-yocto-fundamentals/day-08/source/.gitkeep' </dev/null
write_file '02-yocto-fundamentals/day-08/theory.md' <<'EOF'
# Deploy và boot · Lý thuyết

File Wic chứa phân vùng. File kernel riêng chưa đủ để ghi toàn bộ thẻ.

## Từ cơ chế đến quan sát

aarch64 và xác định được source của root filesystem. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Phân vùng boot khác phân vùng root ở đâu?

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) · [Thực hành](practice.md)
EOF
write_file '02-yocto-fundamentals/day-08/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Deploy và boot

Tín hiệu cần kiểm tra trước tiên — aarch64 và xác định được source của root filesystem.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '02-yocto-fundamentals/day-09/README.md' <<'EOF'
# Ngày 09 · BitBake task

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 10](../../02-yocto-fundamentals/day-10/README.md)

## Mục tiêu

Chỉ ra ba task và đường dẫn log nếu task chạy.

## Kiến thức

do_compile tạo binary, do_install đặt file vào staging, do_package tách package. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Chỉ ra ba task và đường dẫn log nếu task chạy.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Xem task của BusyBox và yêu cầu BitBake chạy đến compile.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -c listtasks busybox
bitbake -c compile busybox
```

**Kết quả mong đợi**  
Chỉ ra ba task và đường dẫn log nếu task chạy.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao yêu cầu compile có thể kết thúc rất nhanh?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '02-yocto-fundamentals/day-09/logs/.gitkeep' </dev/null
write_file '02-yocto-fundamentals/day-09/notes.md' <<'EOF'
# Nhật ký ngày 09

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Vì sao yêu cầu compile có thể kết thúc rất nhanh?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 09](README.md)
EOF
write_file '02-yocto-fundamentals/day-09/practice.md' <<'EOF'
# Thực hành · BitBake task

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Xem task của BusyBox và yêu cầu BitBake chạy đến compile.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -c listtasks busybox
bitbake -c compile busybox
```

**Kết quả mong đợi**  
Chỉ ra ba task và đường dẫn log nếu task chạy.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Chỉ ra ba task và đường dẫn log nếu task chạy. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '02-yocto-fundamentals/day-09/source/.gitkeep' </dev/null
write_file '02-yocto-fundamentals/day-09/theory.md' <<'EOF'
# BitBake task · Lý thuyết

do_compile tạo binary, do_install đặt file vào staging, do_package tách package.

## Từ cơ chế đến quan sát

Chỉ ra ba task và đường dẫn log nếu task chạy. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Vì sao yêu cầu compile có thể kết thúc rất nhanh?

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) · [Thực hành](practice.md)
EOF
write_file '02-yocto-fundamentals/day-09/troubleshooting.md' <<'EOF'
# Điều tra lỗi · BitBake task

Tín hiệu cần kiểm tra trước tiên — Chỉ ra ba task và đường dẫn log nếu task chạy.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '02-yocto-fundamentals/day-10/README.md' <<'EOF'
# Ngày 10 · Biến và override

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 11](../../02-yocto-fundamentals/day-11/README.md)

## Mục tiêu

Ghi MACHINE, distro và một package có trong danh sách.

## Kiến thức

Giá trị cuối phụ thuộc assignment, override và thứ tự mở rộng biến. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi MACHINE, distro và một package có trong danh sách.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc giá trị đã expand và truy nguồn một phép gán trong bitbake -e.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -e core-image-minimal | grep -E '^(MACHINE|OVERRIDES|IMAGE_INSTALL|DISTRO)='
```

**Kết quả mong đợi**  
Ghi MACHINE, distro và một package có trong danh sách.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao :append thường cần khoảng trắng đầu chuỗi?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '02-yocto-fundamentals/day-10/logs/.gitkeep' </dev/null
write_file '02-yocto-fundamentals/day-10/notes.md' <<'EOF'
# Nhật ký ngày 10

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Vì sao :append thường cần khoảng trắng đầu chuỗi?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 10](README.md)
EOF
write_file '02-yocto-fundamentals/day-10/practice.md' <<'EOF'
# Thực hành · Biến và override

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc giá trị đã expand và truy nguồn một phép gán trong bitbake -e.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -e core-image-minimal | grep -E '^(MACHINE|OVERRIDES|IMAGE_INSTALL|DISTRO)='
```

**Kết quả mong đợi**  
Ghi MACHINE, distro và một package có trong danh sách.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi MACHINE, distro và một package có trong danh sách. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '02-yocto-fundamentals/day-10/source/.gitkeep' </dev/null
write_file '02-yocto-fundamentals/day-10/theory.md' <<'EOF'
# Biến và override · Lý thuyết

Giá trị cuối phụ thuộc assignment, override và thứ tự mở rộng biến.

## Từ cơ chế đến quan sát

Ghi MACHINE, distro và một package có trong danh sách. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Vì sao :append thường cần khoảng trắng đầu chuỗi?

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) · [Thực hành](practice.md)
EOF
write_file '02-yocto-fundamentals/day-10/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Biến và override

Tín hiệu cần kiểm tra trước tiên — Ghi MACHINE, distro và một package có trong danh sách.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '02-yocto-fundamentals/day-11/README.md' <<'EOF'
# Ngày 11 · Layer discovery

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 12](../../02-yocto-fundamentals/day-12/README.md)

## Mục tiêu

Provider trỏ tới meta-custom.

## Kiến thức

BBLAYERS chọn layer. BBFILES khai báo đường dẫn recipe được xét. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Provider trỏ tới meta-custom.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc meta-custom/conf/layer.conf và kiểm tra provider của app.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-layers
bitbake-layers show-recipes pi-health
```

**Kết quả mong đợi**  
Provider trỏ tới meta-custom.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Layer priority ảnh hưởng trường hợp nào?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '02-yocto-fundamentals/day-11/logs/.gitkeep' </dev/null
write_file '02-yocto-fundamentals/day-11/notes.md' <<'EOF'
# Nhật ký ngày 11

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Layer priority ảnh hưởng trường hợp nào?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 11](README.md)
EOF
write_file '02-yocto-fundamentals/day-11/practice.md' <<'EOF'
# Thực hành · Layer discovery

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc meta-custom/conf/layer.conf và kiểm tra provider của app.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-layers
bitbake-layers show-recipes pi-health
```

**Kết quả mong đợi**  
Provider trỏ tới meta-custom.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Provider trỏ tới meta-custom. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '02-yocto-fundamentals/day-11/source/.gitkeep' </dev/null
write_file '02-yocto-fundamentals/day-11/theory.md' <<'EOF'
# Layer discovery · Lý thuyết

BBLAYERS chọn layer. BBFILES khai báo đường dẫn recipe được xét.

## Từ cơ chế đến quan sát

Provider trỏ tới meta-custom. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Layer priority ảnh hưởng trường hợp nào?

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) · [Thực hành](practice.md)
EOF
write_file '02-yocto-fundamentals/day-11/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Layer discovery

Tín hiệu cần kiểm tra trước tiên — Provider trỏ tới meta-custom.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '02-yocto-fundamentals/day-12/README.md' <<'EOF'
# Ngày 12 · Recipe ứng dụng

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 13](../../03-advanced-yocto/day-13/README.md)

## Mục tiêu

Tìm thấy /usr/bin/pi-health và service unit.

## Kiến thức

SRC_URI liên kết source với task. Biến D là staging root, bindir là đích trên target. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Tìm thấy /usr/bin/pi-health và service unit.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc recipe pi-health rồi đối chiếu từng lệnh install với pkgdata.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake pi-health
oe-pkgdata-util list-pkg-files pi-health
```

**Kết quả mong đợi**  
Tìm thấy /usr/bin/pi-health và service unit.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Điều gì xảy ra nếu Makefile ghi cứng gcc?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '02-yocto-fundamentals/day-12/logs/.gitkeep' </dev/null
write_file '02-yocto-fundamentals/day-12/notes.md' <<'EOF'
# Nhật ký ngày 12

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Điều gì xảy ra nếu Makefile ghi cứng gcc?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 12](README.md)
EOF
write_file '02-yocto-fundamentals/day-12/practice.md' <<'EOF'
# Thực hành · Recipe ứng dụng

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc recipe pi-health rồi đối chiếu từng lệnh install với pkgdata.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake pi-health
oe-pkgdata-util list-pkg-files pi-health
```

**Kết quả mong đợi**  
Tìm thấy /usr/bin/pi-health và service unit.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Tìm thấy /usr/bin/pi-health và service unit. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '02-yocto-fundamentals/day-12/source/.gitkeep' </dev/null
write_file '02-yocto-fundamentals/day-12/theory.md' <<'EOF'
# Recipe ứng dụng · Lý thuyết

SRC_URI liên kết source với task. Biến D là staging root, bindir là đích trên target.

## Từ cơ chế đến quan sát

Tìm thấy /usr/bin/pi-health và service unit. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Điều gì xảy ra nếu Makefile ghi cứng gcc?

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) · [Thực hành](practice.md)
EOF
write_file '02-yocto-fundamentals/day-12/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Recipe ứng dụng

Tín hiệu cần kiểm tra trước tiên — Tìm thấy /usr/bin/pi-health và service unit.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '03-advanced-yocto/README.md' <<'EOF'
# Advanced Yocto · ngày 13–18

[Trang chủ](../README.md) · [Từ khóa](../keywords/03-advanced-yocto.md) · [Hướng dẫn build](../roadmap/build.md)

## Mục tiêu

Quản lý thay đổi trong layer riêng để tái tạo image từ source.

```mermaid
flowchart TD
    n0["Metadata"] --> n1["Build"] --> n2["Rootfs"] --> n3["Wic"]
```

## Kiến thức

- [ ] bbappend và patch
- [ ] class và include
- [ ] distro policy
- [ ] SDK
- [ ] Wic

## Bài thực hành

- [13 · Append và patch](day-13/README.md) — Tìm một append do BSP cung cấp. Xem recipe đích. Thử thêm EXTRA_OEMAKE vào append của app sau khi ghi baseline.
- [14 · Class và include](day-14/README.md) — Đọc class systemd trong Poky và tra hàm xử lý service. Tách SUMMARY của app vào file .inc rồi require lại khi thực hành mở rộng.
- [15 · Image riêng](day-15/README.md) — Build bsp-lab-image trên PC rồi ghi thẻ theo hướng dẫn. Kiểm tra first boot trực tiếp trên Pi.
- [16 · Distro policy](day-16/README.md) — Đọc cấu hình poky và tìm nơi khai báo INIT_MANAGER. Phác thảo một .conf có require conf/distro/poky.conf.
- [17 · SDK và devtool](day-17/README.md) — Kiểm tra dung lượng, liệt kê task SDK và đọc help trước khi quyết định build SDK.
- [18 · Wic và partition](day-18/README.md) — Tìm file WKS đang được chọn rồi đối chiếu từng part với thẻ đã boot.

## Sản phẩm

Image có app, service và bản ghi cấu hình kèm sơ đồ phân vùng.

## Definition of Done

- [ ] Vẽ đúng thứ tự phân vùng và ghi loại filesystem.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)
EOF
write_file '03-advanced-yocto/day-13/README.md' <<'EOF'
# Ngày 13 · Append và patch

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 14](../../03-advanced-yocto/day-14/README.md)

## Mục tiêu

Lưu một cặp recipe và append thực tế, nêu cách nhận ra append không khớp.

## Kiến thức

bbappend bổ sung metadata cho recipe cùng tên. Patch thay đổi source sau unpack. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Lưu một cặp recipe và append thực tế, nêu cách nhận ra append không khớp.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm một append do BSP cung cấp. Xem recipe đích. Thử thêm EXTRA_OEMAKE vào append của app sau khi ghi baseline.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-appends | head -40
bitbake -e pi-health | grep '^SRC_URI='
```

**Kết quả mong đợi**  
Lưu một cặp recipe và append thực tế, nêu cách nhận ra append không khớp.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Khi nào cần patch source thay vì sửa biến?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '03-advanced-yocto/day-13/logs/.gitkeep' </dev/null
write_file '03-advanced-yocto/day-13/notes.md' <<'EOF'
# Nhật ký ngày 13

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Khi nào cần patch source thay vì sửa biến?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 13](README.md)
EOF
write_file '03-advanced-yocto/day-13/practice.md' <<'EOF'
# Thực hành · Append và patch

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm một append do BSP cung cấp. Xem recipe đích. Thử thêm EXTRA_OEMAKE vào append của app sau khi ghi baseline.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-appends | head -40
bitbake -e pi-health | grep '^SRC_URI='
```

**Kết quả mong đợi**  
Lưu một cặp recipe và append thực tế, nêu cách nhận ra append không khớp.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Lưu một cặp recipe và append thực tế, nêu cách nhận ra append không khớp. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '03-advanced-yocto/day-13/source/.gitkeep' </dev/null
write_file '03-advanced-yocto/day-13/theory.md' <<'EOF'
# Append và patch · Lý thuyết

bbappend bổ sung metadata cho recipe cùng tên. Patch thay đổi source sau unpack.

## Từ cơ chế đến quan sát

Lưu một cặp recipe và append thực tế, nêu cách nhận ra append không khớp. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Khi nào cần patch source thay vì sửa biến?

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html) · [Thực hành](practice.md)
EOF
write_file '03-advanced-yocto/day-13/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Append và patch

Tín hiệu cần kiểm tra trước tiên — Lưu một cặp recipe và append thực tế, nêu cách nhận ra append không khớp.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '03-advanced-yocto/day-14/README.md' <<'EOF'
# Ngày 14 · Class và include

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 15](../../03-advanced-yocto/day-15/README.md)

## Mục tiêu

Nối được biến service trong recipe với unit trong package.

## Kiến thức

inherit dùng lại logic class. require cung cấp metadata chung và báo lỗi khi thiếu file. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Nối được biến service trong recipe với unit trong package.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc class systemd trong Poky và tra hàm xử lý service. Tách SUMMARY của app vào file .inc rồi require lại khi thực hành mở rộng.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
find ../poky/meta -name systemd.bbclass
bitbake -e pi-health | grep '^SYSTEMD_' | head -20
```

**Kết quả mong đợi**  
Nối được biến service trong recipe với unit trong package.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Khi nào dùng class thay cho include?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '03-advanced-yocto/day-14/logs/.gitkeep' </dev/null
write_file '03-advanced-yocto/day-14/notes.md' <<'EOF'
# Nhật ký ngày 14

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Khi nào dùng class thay cho include?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 14](README.md)
EOF
write_file '03-advanced-yocto/day-14/practice.md' <<'EOF'
# Thực hành · Class và include

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc class systemd trong Poky và tra hàm xử lý service. Tách SUMMARY của app vào file .inc rồi require lại khi thực hành mở rộng.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
find ../poky/meta -name systemd.bbclass
bitbake -e pi-health | grep '^SYSTEMD_' | head -20
```

**Kết quả mong đợi**  
Nối được biến service trong recipe với unit trong package.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Nối được biến service trong recipe với unit trong package. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '03-advanced-yocto/day-14/source/.gitkeep' </dev/null
write_file '03-advanced-yocto/day-14/theory.md' <<'EOF'
# Class và include · Lý thuyết

inherit dùng lại logic class. require cung cấp metadata chung và báo lỗi khi thiếu file.

## Từ cơ chế đến quan sát

Nối được biến service trong recipe với unit trong package. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Khi nào dùng class thay cho include?

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html) · [Thực hành](practice.md)
EOF
write_file '03-advanced-yocto/day-14/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Class và include

Tín hiệu cần kiểm tra trước tiên — Nối được biến service trong recipe với unit trong package.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '03-advanced-yocto/day-15/README.md' <<'EOF'
# Ngày 15 · Image riêng

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 16](../../03-advanced-yocto/day-16/README.md)

## Mục tiêu

PID 1 là systemd, service enabled, có mẫu sau boot.

## Kiến thức

IMAGE_INSTALL đưa package vào rootfs. Enable unit tạo liên kết để dịch vụ được khởi động. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] PID 1 là systemd, service enabled, có mẫu sau boot.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Build bsp-lab-image trên PC rồi ghi thẻ theo hướng dẫn. Kiểm tra first boot trực tiếp trên Pi.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
cat /proc/1/comm
systemctl is-enabled pi-health
journalctl -b -u pi-health -n 8 --no-pager
```

**Kết quả mong đợi**  
PID 1 là systemd, service enabled, có mẫu sau boot.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Cách phân biệt thiếu package và thiếu enable?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '03-advanced-yocto/day-15/logs/.gitkeep' </dev/null
write_file '03-advanced-yocto/day-15/notes.md' <<'EOF'
# Nhật ký ngày 15

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Cách phân biệt thiếu package và thiếu enable?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 15](README.md)
EOF
write_file '03-advanced-yocto/day-15/practice.md' <<'EOF'
# Thực hành · Image riêng

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Build bsp-lab-image trên PC rồi ghi thẻ theo hướng dẫn. Kiểm tra first boot trực tiếp trên Pi.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
cat /proc/1/comm
systemctl is-enabled pi-health
journalctl -b -u pi-health -n 8 --no-pager
```

**Kết quả mong đợi**  
PID 1 là systemd, service enabled, có mẫu sau boot.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | PID 1 là systemd, service enabled, có mẫu sau boot. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '03-advanced-yocto/day-15/source/.gitkeep' </dev/null
write_file '03-advanced-yocto/day-15/theory.md' <<'EOF'
# Image riêng · Lý thuyết

IMAGE_INSTALL đưa package vào rootfs. Enable unit tạo liên kết để dịch vụ được khởi động.

## Từ cơ chế đến quan sát

PID 1 là systemd, service enabled, có mẫu sau boot. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Cách phân biệt thiếu package và thiếu enable?

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html) · [Thực hành](practice.md)
EOF
write_file '03-advanced-yocto/day-15/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Image riêng

Tín hiệu cần kiểm tra trước tiên — PID 1 là systemd, service enabled, có mẫu sau boot.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '03-advanced-yocto/day-16/README.md' <<'EOF'
# Ngày 16 · Distro policy

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 17](../../03-advanced-yocto/day-17/README.md)

## Mục tiêu

Ghi một policy, một thuộc tính phần cứng và lý do tách chúng.

## Kiến thức

Distro quyết định policy chung, machine mô tả board. Tách policy để tái sử dụng cho image khác. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi một policy, một thuộc tính phần cứng và lý do tách chúng.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc cấu hình poky và tìm nơi khai báo INIT_MANAGER. Phác thảo một .conf có require conf/distro/poky.conf.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -e bsp-lab-image | grep -E '^(DISTRO|DISTRO_FEATURES|INIT_MANAGER|MACHINE)='
```

**Kết quả mong đợi**  
Ghi một policy, một thuộc tính phần cứng và lý do tách chúng.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Thay init system có thể làm những recipe nào build lại?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '03-advanced-yocto/day-16/logs/.gitkeep' </dev/null
write_file '03-advanced-yocto/day-16/notes.md' <<'EOF'
# Nhật ký ngày 16

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Thay init system có thể làm những recipe nào build lại?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 16](README.md)
EOF
write_file '03-advanced-yocto/day-16/practice.md' <<'EOF'
# Thực hành · Distro policy

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc cấu hình poky và tìm nơi khai báo INIT_MANAGER. Phác thảo một .conf có require conf/distro/poky.conf.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -e bsp-lab-image | grep -E '^(DISTRO|DISTRO_FEATURES|INIT_MANAGER|MACHINE)='
```

**Kết quả mong đợi**  
Ghi một policy, một thuộc tính phần cứng và lý do tách chúng.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi một policy, một thuộc tính phần cứng và lý do tách chúng. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '03-advanced-yocto/day-16/source/.gitkeep' </dev/null
write_file '03-advanced-yocto/day-16/theory.md' <<'EOF'
# Distro policy · Lý thuyết

Distro quyết định policy chung, machine mô tả board. Tách policy để tái sử dụng cho image khác.

## Từ cơ chế đến quan sát

Ghi một policy, một thuộc tính phần cứng và lý do tách chúng. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Thay init system có thể làm những recipe nào build lại?

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html) · [Thực hành](practice.md)
EOF
write_file '03-advanced-yocto/day-16/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Distro policy

Tín hiệu cần kiểm tra trước tiên — Ghi một policy, một thuộc tính phần cứng và lý do tách chúng.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '03-advanced-yocto/day-17/README.md' <<'EOF'
# Ngày 17 · SDK và devtool

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 18](../../03-advanced-yocto/day-18/README.md)

## Mục tiêu

Lưu task và đường dẫn deploy dự kiến. Nếu đủ chỗ chạy bitbake -c populate_sdk bsp-lab-image.

## Kiến thức

SDK cung cấp sysroot và toolchain tương ứng với image. devtool tạo workspace sửa source. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Lưu task và đường dẫn deploy dự kiến. Nếu đủ chỗ chạy bitbake -c populate_sdk bsp-lab-image.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Kiểm tra dung lượng, liệt kê task SDK và đọc help trước khi quyết định build SDK.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
df -h .
devtool status
bitbake -c listtasks bsp-lab-image | grep populate_sdk
```

**Kết quả mong đợi**  
Lưu task và đường dẫn deploy dự kiến. Nếu đủ chỗ chạy bitbake -c populate_sdk bsp-lab-image.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao sysroot cần đi cùng compiler?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '03-advanced-yocto/day-17/logs/.gitkeep' </dev/null
write_file '03-advanced-yocto/day-17/notes.md' <<'EOF'
# Nhật ký ngày 17

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Vì sao sysroot cần đi cùng compiler?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 17](README.md)
EOF
write_file '03-advanced-yocto/day-17/practice.md' <<'EOF'
# Thực hành · SDK và devtool

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Kiểm tra dung lượng, liệt kê task SDK và đọc help trước khi quyết định build SDK.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
df -h .
devtool status
bitbake -c listtasks bsp-lab-image | grep populate_sdk
```

**Kết quả mong đợi**  
Lưu task và đường dẫn deploy dự kiến. Nếu đủ chỗ chạy bitbake -c populate_sdk bsp-lab-image.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Lưu task và đường dẫn deploy dự kiến. Nếu đủ chỗ chạy bitbake -c populate_sdk bsp-lab-image. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '03-advanced-yocto/day-17/source/.gitkeep' </dev/null
write_file '03-advanced-yocto/day-17/theory.md' <<'EOF'
# SDK và devtool · Lý thuyết

SDK cung cấp sysroot và toolchain tương ứng với image. devtool tạo workspace sửa source.

## Từ cơ chế đến quan sát

Lưu task và đường dẫn deploy dự kiến. Nếu đủ chỗ chạy bitbake -c populate_sdk bsp-lab-image. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Vì sao sysroot cần đi cùng compiler?

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html) · [Thực hành](practice.md)
EOF
write_file '03-advanced-yocto/day-17/troubleshooting.md' <<'EOF'
# Điều tra lỗi · SDK và devtool

Tín hiệu cần kiểm tra trước tiên — Lưu task và đường dẫn deploy dự kiến. Nếu đủ chỗ chạy bitbake -c populate_sdk bsp-lab-image.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '03-advanced-yocto/day-18/README.md' <<'EOF'
# Ngày 18 · Wic và partition

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 19](../../04-bootloader/day-19/README.md)

## Mục tiêu

Vẽ đúng thứ tự phân vùng và ghi loại filesystem.

## Kiến thức

WKS mô tả cách kết hợp boot files, rootfs và partition table. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Vẽ đúng thứ tự phân vùng và ghi loại filesystem.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm file WKS đang được chọn rồi đối chiếu từng part với thẻ đã boot.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -e bsp-lab-image | grep -E '^(WKS_FILE|WKS_FULL_PATH|IMAGE_FSTYPES)='
find ../meta-raspberrypi -name '*.wks*'
```

**Kết quả mong đợi**  
Vẽ đúng thứ tự phân vùng và ghi loại filesystem.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Nếu thay root partition, chỗ nào còn tham chiếu root cũ?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '03-advanced-yocto/day-18/logs/.gitkeep' </dev/null
write_file '03-advanced-yocto/day-18/notes.md' <<'EOF'
# Nhật ký ngày 18

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Nếu thay root partition, chỗ nào còn tham chiếu root cũ?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 18](README.md)
EOF
write_file '03-advanced-yocto/day-18/practice.md' <<'EOF'
# Thực hành · Wic và partition

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm file WKS đang được chọn rồi đối chiếu từng part với thẻ đã boot.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -e bsp-lab-image | grep -E '^(WKS_FILE|WKS_FULL_PATH|IMAGE_FSTYPES)='
find ../meta-raspberrypi -name '*.wks*'
```

**Kết quả mong đợi**  
Vẽ đúng thứ tự phân vùng và ghi loại filesystem.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Vẽ đúng thứ tự phân vùng và ghi loại filesystem. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '03-advanced-yocto/day-18/source/.gitkeep' </dev/null
write_file '03-advanced-yocto/day-18/theory.md' <<'EOF'
# Wic và partition · Lý thuyết

WKS mô tả cách kết hợp boot files, rootfs và partition table.

## Từ cơ chế đến quan sát

Vẽ đúng thứ tự phân vùng và ghi loại filesystem. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Nếu thay root partition, chỗ nào còn tham chiếu root cũ?

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html) · [Thực hành](practice.md)
EOF
write_file '03-advanced-yocto/day-18/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Wic và partition

Tín hiệu cần kiểm tra trước tiên — Vẽ đúng thứ tự phân vùng và ghi loại filesystem.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '04-bootloader/README.md' <<'EOF'
# Bootloader · ngày 19–23

[Trang chủ](../README.md) · [Từ khóa](../keywords/04-bootloader.md) · [Hướng dẫn build](../roadmap/build.md)

## Mục tiêu

Dựa vào log để tìm điểm dừng trong chuỗi boot của Pi 5.

```mermaid
flowchart TD
    n0["Boot ROM"] --> n1["EEPROM"] --> n2["Firmware"] --> n3["Kernel"] --> n4["PID 1"]
```

## Kiến thức

- [ ] EEPROM
- [ ] config.txt
- [ ] cmdline.txt
- [ ] DTB
- [ ] U-Boot và provider
- [ ] rootfs

## Bài thực hành

- [19 · Boot ROM và EEPROM](day-19/README.md) — Ghi thông tin bootloader có trong Device Tree và mốc kernel sớm nhất còn giữ.
- [20 · Kernel command line](day-20/README.md) — Tách tham số trên từng dòng rồi so root= với mount thật.
- [21 · U-Boot và Pi 5](day-21/README.md) — Làm checklist xác minh U-Boot trong hướng dẫn build. Ghi provider, version, machine override và bằng chứng hỗ trợ.
- [22 · Rootfs và dữ liệu bền vững](day-22/README.md) — Đối chiếu fstab với mount thật và xác định nơi dữ liệu của app sẽ nằm.
- [23 · Khoanh vùng lỗi boot](day-23/README.md) — Đọc boot log. Phân loại ba tình huống firmware không đọc thẻ, kernel chờ root và service lỗi.

## Sản phẩm

Một bảng nối từng bước boot với bằng chứng và nguồn log.

## Definition of Done

- [ ] Có bảng triệu chứng, bằng chứng và bước chẩn đoán cho ba lỗi.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)
EOF
write_file '04-bootloader/day-19/README.md' <<'EOF'
# Ngày 19 · Boot ROM và EEPROM

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 20](../../04-bootloader/day-20/README.md)

## Mục tiêu

Tách được bằng chứng trước kernel và sau khi kernel chạy.

## Kiến thức

Firmware chọn boot media trước khi kernel tạo log. dmesg bắt đầu khi kernel đã chạy. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Tách được bằng chứng trước kernel và sau khi kernel chạy.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Ghi thông tin bootloader có trong Device Tree và mốc kernel sớm nhất còn giữ.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
ls /proc/device-tree/chosen
dmesg | head -15
```

**Kết quả mong đợi**  
Tách được bằng chứng trước kernel và sau khi kernel chạy.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Mất nguồn ở tầng firmware có để lại journal không?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '04-bootloader/day-19/logs/.gitkeep' </dev/null
write_file '04-bootloader/day-19/notes.md' <<'EOF'
# Nhật ký ngày 19

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Mất nguồn ở tầng firmware có để lại journal không?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 19](README.md)
EOF
write_file '04-bootloader/day-19/practice.md' <<'EOF'
# Thực hành · Boot ROM và EEPROM

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Ghi thông tin bootloader có trong Device Tree và mốc kernel sớm nhất còn giữ.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
ls /proc/device-tree/chosen
dmesg | head -15
```

**Kết quả mong đợi**  
Tách được bằng chứng trước kernel và sau khi kernel chạy.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Tách được bằng chứng trước kernel và sau khi kernel chạy. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '04-bootloader/day-19/source/.gitkeep' </dev/null
write_file '04-bootloader/day-19/theory.md' <<'EOF'
# Boot ROM và EEPROM · Lý thuyết

Firmware chọn boot media trước khi kernel tạo log. dmesg bắt đầu khi kernel đã chạy.

## Từ cơ chế đến quan sát

Tách được bằng chứng trước kernel và sau khi kernel chạy. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Mất nguồn ở tầng firmware có để lại journal không?

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) · [Thực hành](practice.md)
EOF
write_file '04-bootloader/day-19/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Boot ROM và EEPROM

Tín hiệu cần kiểm tra trước tiên — Tách được bằng chứng trước kernel và sau khi kernel chạy.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '04-bootloader/day-20/README.md' <<'EOF'
# Ngày 20 · Kernel command line

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 21](../../04-bootloader/day-21/README.md)

## Mục tiêu

Xác định root, kiểu filesystem và console nếu có.

## Kiến thức

Firmware nạp cấu hình từ FAT. Kernel diễn giải root= và console=. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Xác định root, kiểu filesystem và console nếu có.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Tách tham số trên từng dòng rồi so root= với mount thật.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
tr ' ' '\n' </proc/cmdline
findmnt -no SOURCE,FSTYPE /
```

**Kết quả mong đợi**  
Xác định root, kiểu filesystem và console nếu có.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Nếu root= dùng PARTUUID, cần tra thông tin gì?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '04-bootloader/day-20/logs/.gitkeep' </dev/null
write_file '04-bootloader/day-20/notes.md' <<'EOF'
# Nhật ký ngày 20

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Nếu root= dùng PARTUUID, cần tra thông tin gì?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 20](README.md)
EOF
write_file '04-bootloader/day-20/practice.md' <<'EOF'
# Thực hành · Kernel command line

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Tách tham số trên từng dòng rồi so root= với mount thật.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
tr ' ' '\n' </proc/cmdline
findmnt -no SOURCE,FSTYPE /
```

**Kết quả mong đợi**  
Xác định root, kiểu filesystem và console nếu có.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Xác định root, kiểu filesystem và console nếu có. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '04-bootloader/day-20/source/.gitkeep' </dev/null
write_file '04-bootloader/day-20/theory.md' <<'EOF'
# Kernel command line · Lý thuyết

Firmware nạp cấu hình từ FAT. Kernel diễn giải root= và console=.

## Từ cơ chế đến quan sát

Xác định root, kiểu filesystem và console nếu có. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Nếu root= dùng PARTUUID, cần tra thông tin gì?

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) · [Thực hành](practice.md)
EOF
write_file '04-bootloader/day-20/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Kernel command line

Tín hiệu cần kiểm tra trước tiên — Xác định root, kiểu filesystem và console nếu có.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '04-bootloader/day-21/README.md' <<'EOF'
# Ngày 21 · U-Boot và Pi 5

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 22](../../04-bootloader/day-22/README.md)

## Mục tiêu

Ghi kết luận có nguồn hoặc trạng thái chưa xác nhận trên Pi 5.

## Kiến thức

Sự tồn tại của recipe khác với khả năng boot trên revision board cụ thể. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi kết luận có nguồn hoặc trạng thái chưa xác nhận trên Pi 5.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Làm checklist xác minh U-Boot trong hướng dẫn build. Ghi provider, version, machine override và bằng chứng hỗ trợ.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-recipes 'u-boot*'
git -C ../meta-raspberrypi grep -in 'u-boot' -- conf/machine | head -25
```

**Kết quả mong đợi**  
Ghi kết luận có nguồn hoặc trạng thái chưa xác nhận trên Pi 5.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Defconfig nào thực sự được revision đang dùng hỗ trợ?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '04-bootloader/day-21/logs/.gitkeep' </dev/null
write_file '04-bootloader/day-21/notes.md' <<'EOF'
# Nhật ký ngày 21

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Defconfig nào thực sự được revision đang dùng hỗ trợ?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 21](README.md)
EOF
write_file '04-bootloader/day-21/practice.md' <<'EOF'
# Thực hành · U-Boot và Pi 5

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Làm checklist xác minh U-Boot trong hướng dẫn build. Ghi provider, version, machine override và bằng chứng hỗ trợ.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake-layers show-recipes 'u-boot*'
git -C ../meta-raspberrypi grep -in 'u-boot' -- conf/machine | head -25
```

**Kết quả mong đợi**  
Ghi kết luận có nguồn hoặc trạng thái chưa xác nhận trên Pi 5.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi kết luận có nguồn hoặc trạng thái chưa xác nhận trên Pi 5. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '04-bootloader/day-21/source/.gitkeep' </dev/null
write_file '04-bootloader/day-21/theory.md' <<'EOF'
# U-Boot và Pi 5 · Lý thuyết

Sự tồn tại của recipe khác với khả năng boot trên revision board cụ thể.

## Từ cơ chế đến quan sát

Ghi kết luận có nguồn hoặc trạng thái chưa xác nhận trên Pi 5. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Defconfig nào thực sự được revision đang dùng hỗ trợ?

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) · [Thực hành](practice.md)
EOF
write_file '04-bootloader/day-21/troubleshooting.md' <<'EOF'
# Điều tra lỗi · U-Boot và Pi 5

Tín hiệu cần kiểm tra trước tiên — Ghi kết luận có nguồn hoặc trạng thái chưa xác nhận trên Pi 5.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '04-bootloader/day-22/README.md' <<'EOF'
# Ngày 22 · Rootfs và dữ liệu bền vững

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 23](../../04-bootloader/day-23/README.md)

## Mục tiêu

Lập bảng mountpoint, source và kỳ vọng sau reboot.

## Kiến thức

tmpfs mất nội dung khi reboot. Một mount riêng có thể tồn tại qua thay đổi rootfs. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Lập bảng mountpoint, source và kỳ vọng sau reboot.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Đối chiếu fstab với mount thật và xác định nơi dữ liệu của app sẽ nằm.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
cat /etc/fstab
findmnt -T /var
findmnt -T /run
findmnt -T /
```

**Kết quả mong đợi**  
Lập bảng mountpoint, source và kỳ vọng sau reboot.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Dùng /var có luôn giữ được dữ liệu qua đổi slot không?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '04-bootloader/day-22/logs/.gitkeep' </dev/null
write_file '04-bootloader/day-22/notes.md' <<'EOF'
# Nhật ký ngày 22

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Dùng /var có luôn giữ được dữ liệu qua đổi slot không?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 22](README.md)
EOF
write_file '04-bootloader/day-22/practice.md' <<'EOF'
# Thực hành · Rootfs và dữ liệu bền vững

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Đối chiếu fstab với mount thật và xác định nơi dữ liệu của app sẽ nằm.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
cat /etc/fstab
findmnt -T /var
findmnt -T /run
findmnt -T /
```

**Kết quả mong đợi**  
Lập bảng mountpoint, source và kỳ vọng sau reboot.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Lập bảng mountpoint, source và kỳ vọng sau reboot. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '04-bootloader/day-22/source/.gitkeep' </dev/null
write_file '04-bootloader/day-22/theory.md' <<'EOF'
# Rootfs và dữ liệu bền vững · Lý thuyết

tmpfs mất nội dung khi reboot. Một mount riêng có thể tồn tại qua thay đổi rootfs.

## Từ cơ chế đến quan sát

Lập bảng mountpoint, source và kỳ vọng sau reboot. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Dùng /var có luôn giữ được dữ liệu qua đổi slot không?

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) · [Thực hành](practice.md)
EOF
write_file '04-bootloader/day-22/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Rootfs và dữ liệu bền vững

Tín hiệu cần kiểm tra trước tiên — Lập bảng mountpoint, source và kỳ vọng sau reboot.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '04-bootloader/day-23/README.md' <<'EOF'
# Ngày 23 · Khoanh vùng lỗi boot

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 24](../../05-linux-kernel/day-24/README.md)

## Mục tiêu

Có bảng triệu chứng, bằng chứng và bước chẩn đoán cho ba lỗi.

## Kiến thức

Dấu vết cuối cùng có giá trị giúp chọn tầng cần kiểm tra tiếp. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có bảng triệu chứng, bằng chứng và bước chẩn đoán cho ba lỗi.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Đọc boot log. Phân loại ba tình huống firmware không đọc thẻ, kernel chờ root và service lỗi.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
dmesg | grep -Ei 'mmc|root|VFS' | tail -20
systemctl --failed --no-pager
```

**Kết quả mong đợi**  
Có bảng triệu chứng, bằng chứng và bước chẩn đoán cho ba lỗi.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Nếu không vào được user space thì tìm log ở đâu?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '04-bootloader/day-23/logs/.gitkeep' </dev/null
write_file '04-bootloader/day-23/notes.md' <<'EOF'
# Nhật ký ngày 23

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Nếu không vào được user space thì tìm log ở đâu?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 23](README.md)
EOF
write_file '04-bootloader/day-23/practice.md' <<'EOF'
# Thực hành · Khoanh vùng lỗi boot

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Đọc boot log. Phân loại ba tình huống firmware không đọc thẻ, kernel chờ root và service lỗi.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
dmesg | grep -Ei 'mmc|root|VFS' | tail -20
systemctl --failed --no-pager
```

**Kết quả mong đợi**  
Có bảng triệu chứng, bằng chứng và bước chẩn đoán cho ba lỗi.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có bảng triệu chứng, bằng chứng và bước chẩn đoán cho ba lỗi. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '04-bootloader/day-23/source/.gitkeep' </dev/null
write_file '04-bootloader/day-23/theory.md' <<'EOF'
# Khoanh vùng lỗi boot · Lý thuyết

Dấu vết cuối cùng có giá trị giúp chọn tầng cần kiểm tra tiếp.

## Từ cơ chế đến quan sát

Có bảng triệu chứng, bằng chứng và bước chẩn đoán cho ba lỗi. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Nếu không vào được user space thì tìm log ở đâu?

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap) · [Thực hành](practice.md)
EOF
write_file '04-bootloader/day-23/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Khoanh vùng lỗi boot

Tín hiệu cần kiểm tra trước tiên — Có bảng triệu chứng, bằng chứng và bước chẩn đoán cho ba lỗi.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '05-linux-kernel/README.md' <<'EOF'
# Linux Kernel · ngày 24–29

[Trang chủ](../README.md) · [Từ khóa](../keywords/05-linux-kernel.md) · [Hướng dẫn build](../roadmap/build.md)

## Mục tiêu

Theo dõi một kernel configuration và đóng gói module ngoài cây.

```mermaid
flowchart TD
    n0["Kconfig"] --> n1["Kbuild"] --> n2["Module"] --> n3["Kernel log"]
```

## Kiến thức

- [ ] Kconfig
- [ ] Kbuild
- [ ] vermagic
- [ ] module lifecycle
- [ ] kernel memory
- [ ] kernel recipe

## Bài thực hành

- [24 · Kiến trúc kernel](day-24/README.md) — Chọn một dòng trong mỗi file và mô tả subsystem tạo ra nó.
- [25 · Source tree](day-25/README.md) — Tìm đường dẫn source và build thực tế. Chạy patch trước khi đọc tree.
- [26 · Kconfig và Kbuild](day-26/README.md) — Tìm CONFIG_MODULES trong cấu hình đã sinh. Với menuconfig hãy thoát không lưu khi chỉ khảo sát.
- [27 · Module đầu tiên](day-27/README.md) — Đọc module pi-hello, build qua recipe và tìm package tạo ra.
- [28 · Kernel memory và context](day-28/README.md) — Đọc driver mẫu. Theo luồng read từ user space tới simple_read_from_buffer và tìm cách quản lý lifetime.
- [29 · Tích hợp module vào image](day-29/README.md) — Build và flash bsp-driver-image theo hướng dẫn. Thử nạp gỡ pi-hello trên Pi.

## Sản phẩm

Kernel release, package module và hai dòng log nạp/gỡ.

## Definition of Done

- [ ] Có log init và exit, kernel release phù hợp.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)
EOF
write_file '05-linux-kernel/day-24/README.md' <<'EOF'
# Ngày 24 · Kiến trúc kernel

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 25](../../05-linux-kernel/day-25/README.md)

## Mục tiêu

Ghi kernel release và ba ví dụ gắn với subsystem.

## Kiến thức

Kernel cung cấp syscall, scheduler, VFS và quản lý bộ nhớ. /proc phản ánh một phần các subsystem này. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi kernel release và ba ví dụ gắn với subsystem.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Chọn một dòng trong mỗi file và mô tả subsystem tạo ra nó.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
uname -r
head -5 /proc/meminfo
head -5 /proc/filesystems
head -5 /proc/interrupts
```

**Kết quả mong đợi**  
Ghi kernel release và ba ví dụ gắn với subsystem.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Trong lần đọc /proc/meminfo, dữ liệu đến từ đâu?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '05-linux-kernel/day-24/logs/.gitkeep' </dev/null
write_file '05-linux-kernel/day-24/notes.md' <<'EOF'
# Nhật ký ngày 24

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Trong lần đọc /proc/meminfo, dữ liệu đến từ đâu?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 24](README.md)
EOF
write_file '05-linux-kernel/day-24/practice.md' <<'EOF'
# Thực hành · Kiến trúc kernel

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Chọn một dòng trong mỗi file và mô tả subsystem tạo ra nó.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
uname -r
head -5 /proc/meminfo
head -5 /proc/filesystems
head -5 /proc/interrupts
```

**Kết quả mong đợi**  
Ghi kernel release và ba ví dụ gắn với subsystem.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi kernel release và ba ví dụ gắn với subsystem. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '05-linux-kernel/day-24/source/.gitkeep' </dev/null
write_file '05-linux-kernel/day-24/theory.md' <<'EOF'
# Kiến trúc kernel · Lý thuyết

Kernel cung cấp syscall, scheduler, VFS và quản lý bộ nhớ. /proc phản ánh một phần các subsystem này.

## Từ cơ chế đến quan sát

Ghi kernel release và ba ví dụ gắn với subsystem. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Trong lần đọc /proc/meminfo, dữ liệu đến từ đâu?

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [Thực hành](practice.md)
EOF
write_file '05-linux-kernel/day-24/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Kiến trúc kernel

Tín hiệu cần kiểm tra trước tiên — Ghi kernel release và ba ví dụ gắn với subsystem.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '05-linux-kernel/day-25/README.md' <<'EOF'
# Ngày 25 · Source tree

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 26](../../05-linux-kernel/day-26/README.md)

## Mục tiêu

Tìm được drivers, arch/arm64, include và revision nguồn kernel.

## Kiến thức

Thư mục S của kernel recipe có thể khác thư mục B chứa .config và object. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Tìm được drivers, arch/arm64, include và revision nguồn kernel.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm đường dẫn source và build thực tế. Chạy patch trước khi đọc tree.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -c patch virtual/kernel
bitbake -e virtual/kernel | grep -E '^(S|B|PN|PV|SRCREV)='
```

**Kết quả mong đợi**  
Tìm được drivers, arch/arm64, include và revision nguồn kernel.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao không lấy source từ một kernel bất kỳ để build module?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '05-linux-kernel/day-25/logs/.gitkeep' </dev/null
write_file '05-linux-kernel/day-25/notes.md' <<'EOF'
# Nhật ký ngày 25

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Vì sao không lấy source từ một kernel bất kỳ để build module?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 25](README.md)
EOF
write_file '05-linux-kernel/day-25/practice.md' <<'EOF'
# Thực hành · Source tree

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm đường dẫn source và build thực tế. Chạy patch trước khi đọc tree.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -c patch virtual/kernel
bitbake -e virtual/kernel | grep -E '^(S|B|PN|PV|SRCREV)='
```

**Kết quả mong đợi**  
Tìm được drivers, arch/arm64, include và revision nguồn kernel.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Tìm được drivers, arch/arm64, include và revision nguồn kernel. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '05-linux-kernel/day-25/source/.gitkeep' </dev/null
write_file '05-linux-kernel/day-25/theory.md' <<'EOF'
# Source tree · Lý thuyết

Thư mục S của kernel recipe có thể khác thư mục B chứa .config và object.

## Từ cơ chế đến quan sát

Tìm được drivers, arch/arm64, include và revision nguồn kernel. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Vì sao không lấy source từ một kernel bất kỳ để build module?

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [Thực hành](practice.md)
EOF
write_file '05-linux-kernel/day-25/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Source tree

Tín hiệu cần kiểm tra trước tiên — Tìm được drivers, arch/arm64, include và revision nguồn kernel.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '05-linux-kernel/day-26/README.md' <<'EOF'
# Ngày 26 · Kconfig và Kbuild

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 27](../../05-linux-kernel/day-27/README.md)

## Mục tiêu

Giải thích y, m, unset và xác nhận hỗ trợ modules của target.

## Kiến thức

Kconfig xác định lựa chọn. Kbuild dùng lựa chọn để compile built-in hoặc module. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Giải thích y, m, unset và xác nhận hỗ trợ modules của target.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm CONFIG_MODULES trong cấu hình đã sinh. Với menuconfig hãy thoát không lưu khi chỉ khảo sát.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -c configure virtual/kernel
dir=$(bitbake -e virtual/kernel | sed -n 's/^B="\(.*\)"$/\1/p')
grep '^CONFIG_MODULES=' "$dir/.config"
```

**Kết quả mong đợi**  
Giải thích y, m, unset và xác nhận hỗ trợ modules của target.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Chỉnh trực tiếp .config có tồn tại khi clean build không?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '05-linux-kernel/day-26/logs/.gitkeep' </dev/null
write_file '05-linux-kernel/day-26/notes.md' <<'EOF'
# Nhật ký ngày 26

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Chỉnh trực tiếp .config có tồn tại khi clean build không?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 26](README.md)
EOF
write_file '05-linux-kernel/day-26/practice.md' <<'EOF'
# Thực hành · Kconfig và Kbuild

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Tìm CONFIG_MODULES trong cấu hình đã sinh. Với menuconfig hãy thoát không lưu khi chỉ khảo sát.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake -c configure virtual/kernel
dir=$(bitbake -e virtual/kernel | sed -n 's/^B="\(.*\)"$/\1/p')
grep '^CONFIG_MODULES=' "$dir/.config"
```

**Kết quả mong đợi**  
Giải thích y, m, unset và xác nhận hỗ trợ modules của target.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Giải thích y, m, unset và xác nhận hỗ trợ modules của target. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '05-linux-kernel/day-26/source/.gitkeep' </dev/null
write_file '05-linux-kernel/day-26/theory.md' <<'EOF'
# Kconfig và Kbuild · Lý thuyết

Kconfig xác định lựa chọn. Kbuild dùng lựa chọn để compile built-in hoặc module.

## Từ cơ chế đến quan sát

Giải thích y, m, unset và xác nhận hỗ trợ modules của target. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Chỉnh trực tiếp .config có tồn tại khi clean build không?

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [Thực hành](practice.md)
EOF
write_file '05-linux-kernel/day-26/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Kconfig và Kbuild

Tín hiệu cần kiểm tra trước tiên — Giải thích y, m, unset và xác nhận hỗ trợ modules của target.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '05-linux-kernel/day-27/README.md' <<'EOF'
# Ngày 27 · Module đầu tiên

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 28](../../05-linux-kernel/day-28/README.md)

## Mục tiêu

Lưu tên package module và vị trí .ko theo pkgdata.

## Kiến thức

Module có mã init và exit. Kbuild chọn header theo kernel đích. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Lưu tên package module và vị trí .ko theo pkgdata.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc module pi-hello, build qua recipe và tìm package tạo ra.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake pi-hello
oe-pkgdata-util list-pkgs | grep pi-hello
```

**Kết quả mong đợi**  
Lưu tên package module và vị trí .ko theo pkgdata.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao một module nạp được vẫn có thể chưa quản lý device?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '05-linux-kernel/day-27/logs/.gitkeep' </dev/null
write_file '05-linux-kernel/day-27/notes.md' <<'EOF'
# Nhật ký ngày 27

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Vì sao một module nạp được vẫn có thể chưa quản lý device?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 27](README.md)
EOF
write_file '05-linux-kernel/day-27/practice.md' <<'EOF'
# Thực hành · Module đầu tiên

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · terminal đã source môi trường BitBake, đang ở ~/pi5-work/build**

Đọc module pi-hello, build qua recipe và tìm package tạo ra.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
bitbake pi-hello
oe-pkgdata-util list-pkgs | grep pi-hello
```

**Kết quả mong đợi**  
Lưu tên package module và vị trí .ko theo pkgdata.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Lưu tên package module và vị trí .ko theo pkgdata. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '05-linux-kernel/day-27/source/.gitkeep' </dev/null
write_file '05-linux-kernel/day-27/theory.md' <<'EOF'
# Module đầu tiên · Lý thuyết

Module có mã init và exit. Kbuild chọn header theo kernel đích.

## Từ cơ chế đến quan sát

Lưu tên package module và vị trí .ko theo pkgdata. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Vì sao một module nạp được vẫn có thể chưa quản lý device?

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [Thực hành](practice.md)
EOF
write_file '05-linux-kernel/day-27/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Module đầu tiên

Tín hiệu cần kiểm tra trước tiên — Lưu tên package module và vị trí .ko theo pkgdata.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '05-linux-kernel/day-28/README.md' <<'EOF'
# Ngày 28 · Kernel memory và context

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 29](../../05-linux-kernel/day-29/README.md)

## Mục tiêu

Vẽ luồng copy dữ liệu và ghi một trường hợp không được sleep.

## Kiến thức

User pointer phải được truy cập bằng API an toàn. Một thao tác có thể sleep cần đúng context. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Vẽ luồng copy dữ liệu và ghi một trường hợp không được sleep.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Đọc driver mẫu. Theo luồng read từ user space tới simple_read_from_buffer và tìm cách quản lý lifetime.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
grep -nE 'read|probe|misc|devm_' kernel-modules/pi-lab/pi-lab.c
```

**Kết quả mong đợi**  
Vẽ luồng copy dữ liệu và ghi một trường hợp không được sleep.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Nếu device bị unbind lúc file đang mở, callback còn dùng vùng nhớ nào?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '05-linux-kernel/day-28/logs/.gitkeep' </dev/null
write_file '05-linux-kernel/day-28/notes.md' <<'EOF'
# Nhật ký ngày 28

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Nếu device bị unbind lúc file đang mở, callback còn dùng vùng nhớ nào?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 28](README.md)
EOF
write_file '05-linux-kernel/day-28/practice.md' <<'EOF'
# Thực hành · Kernel memory và context

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Đọc driver mẫu. Theo luồng read từ user space tới simple_read_from_buffer và tìm cách quản lý lifetime.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```bash
grep -nE 'read|probe|misc|devm_' kernel-modules/pi-lab/pi-lab.c
```

**Kết quả mong đợi**  
Vẽ luồng copy dữ liệu và ghi một trường hợp không được sleep.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Vẽ luồng copy dữ liệu và ghi một trường hợp không được sleep. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '05-linux-kernel/day-28/source/.gitkeep' </dev/null
write_file '05-linux-kernel/day-28/theory.md' <<'EOF'
# Kernel memory và context · Lý thuyết

User pointer phải được truy cập bằng API an toàn. Một thao tác có thể sleep cần đúng context.

## Từ cơ chế đến quan sát

Vẽ luồng copy dữ liệu và ghi một trường hợp không được sleep. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Nếu device bị unbind lúc file đang mở, callback còn dùng vùng nhớ nào?

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [Thực hành](practice.md)
EOF
write_file '05-linux-kernel/day-28/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Kernel memory và context

Tín hiệu cần kiểm tra trước tiên — Vẽ luồng copy dữ liệu và ghi một trường hợp không được sleep.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '05-linux-kernel/day-29/README.md' <<'EOF'
# Ngày 29 · Tích hợp module vào image

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 30](../../06-device-tree/day-30/README.md)

## Mục tiêu

Có log init và exit, kernel release phù hợp.

## Kiến thức

Kernel module cần đúng ABI của kernel đang chạy. modprobe xử lý dependency. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có log init và exit, kernel release phù hợp.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Build và flash bsp-driver-image theo hướng dẫn. Thử nạp gỡ pi-hello trên Pi.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
uname -r
modinfo -F vermagic pi-hello
modprobe pi-hello
rmmod pi_hello
dmesg | grep pi-hello
```

**Kết quả mong đợi**  
Có log init và exit, kernel release phù hợp.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Phân biệt invalid module format với module not found thế nào?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '05-linux-kernel/day-29/logs/.gitkeep' </dev/null
write_file '05-linux-kernel/day-29/notes.md' <<'EOF'
# Nhật ký ngày 29

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Phân biệt invalid module format với module not found thế nào?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 29](README.md)
EOF
write_file '05-linux-kernel/day-29/practice.md' <<'EOF'
# Thực hành · Tích hợp module vào image

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Build và flash bsp-driver-image theo hướng dẫn. Thử nạp gỡ pi-hello trên Pi.

Cần hoàn thành [hướng dẫn build](../../roadmap/build.md) tới bước liên quan.

```sh
uname -r
modinfo -F vermagic pi-hello
modprobe pi-hello
rmmod pi_hello
dmesg | grep pi-hello
```

**Kết quả mong đợi**  
Có log init và exit, kernel release phù hợp.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có log init và exit, kernel release phù hợp. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '05-linux-kernel/day-29/source/.gitkeep' </dev/null
write_file '05-linux-kernel/day-29/theory.md' <<'EOF'
# Tích hợp module vào image · Lý thuyết

Kernel module cần đúng ABI của kernel đang chạy. modprobe xử lý dependency.

## Từ cơ chế đến quan sát

Có log init và exit, kernel release phù hợp. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Phân biệt invalid module format với module not found thế nào?

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [Thực hành](practice.md)
EOF
write_file '05-linux-kernel/day-29/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Tích hợp module vào image

Tín hiệu cần kiểm tra trước tiên — Có log init và exit, kernel release phù hợp.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '06-device-tree/README.md' <<'EOF'
# Device Tree · ngày 30–31

[Trang chủ](../README.md) · [Từ khóa](../keywords/06-device-tree.md) · [Overlay và driver](../device-tree-overlays/README.md)

## Mục tiêu

Đọc cây runtime và thêm một node thử nghiệm không dùng chân GPIO.

```mermaid
flowchart TD
    n0["DTS"] --> n1["DTBO"] --> n2["Firmware"] --> n3["Live tree"]
```

## Kiến thức

- [ ] DTS và DTB
- [ ] compatible
- [ ] phandle
- [ ] overlay
- [ ] status

## Bài thực hành

- [30 · Đọc Device Tree](day-30/README.md) — Đọc model, compatible và tìm một node có status trong live tree.
- [31 · Tạo overlay](day-31/README.md) — Build DTBO, decompile rồi cài theo hướng dẫn overlay. Sau reboot đối chiếu compatible.

## Sản phẩm

Source overlay, bản decompile và thuộc tính thực tế từ board.

## Definition of Done

- [ ] PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[docs.kernel.org](https://docs.kernel.org/devicetree/overlay-notes.html) · [www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html)
EOF
write_file '06-device-tree/day-30/README.md' <<'EOF'
# Ngày 30 · Đọc Device Tree

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 31](../../06-device-tree/day-31/README.md)

## Mục tiêu

Ghi model, một compatible và path của node.

## Kiến thức

DTB chứa node và property. Chuỗi compatible dùng NUL phân tách nhiều giá trị. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi model, một compatible và path của node.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Đọc model, compatible và tìm một node có status trong live tree.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
tr '\0' '\n' </proc/device-tree/model
tr '\0' '\n' </proc/device-tree/compatible
find /sys/firmware/devicetree/base -name status | head
```

**Kết quả mong đợi**  
Ghi model, một compatible và path của node.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Node không có status được Linux diễn giải thế nào?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/devicetree/overlay-notes.html) · [www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '06-device-tree/day-30/logs/.gitkeep' </dev/null
write_file '06-device-tree/day-30/notes.md' <<'EOF'
# Nhật ký ngày 30

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Node không có status được Linux diễn giải thế nào?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 30](README.md)
EOF
write_file '06-device-tree/day-30/practice.md' <<'EOF'
# Thực hành · Đọc Device Tree

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Đọc model, compatible và tìm một node có status trong live tree.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
tr '\0' '\n' </proc/device-tree/model
tr '\0' '\n' </proc/device-tree/compatible
find /sys/firmware/devicetree/base -name status | head
```

**Kết quả mong đợi**  
Ghi model, một compatible và path của node.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi model, một compatible và path của node. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '06-device-tree/day-30/source/.gitkeep' </dev/null
write_file '06-device-tree/day-30/theory.md' <<'EOF'
# Đọc Device Tree · Lý thuyết

DTB chứa node và property. Chuỗi compatible dùng NUL phân tách nhiều giá trị.

## Từ cơ chế đến quan sát

Ghi model, một compatible và path của node. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Node không có status được Linux diễn giải thế nào?

[docs.kernel.org](https://docs.kernel.org/devicetree/overlay-notes.html) · [www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [Thực hành](practice.md)
EOF
write_file '06-device-tree/day-30/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Đọc Device Tree

Tín hiệu cần kiểm tra trước tiên — Ghi model, một compatible và path của node.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '06-device-tree/day-31/README.md' <<'EOF'
# Ngày 31 · Tạo overlay

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 32](../../07-device-drivers/day-32/README.md)

## Mục tiêu

PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot.

## Kiến thức

Fragment nhắm vào node cha và bổ sung node con. Overlay mẫu tạo một platform device ảo. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Build DTBO, decompile rồi cài theo hướng dẫn overlay. Sau reboot đối chiếu compatible.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```bash
make -C device-tree-overlays
dtc -I dtb -O dts device-tree-overlays/pi-lab.dtbo | grep compatible
```

**Kết quả mong đợi**  
PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao build DTBO thành công chưa chứng minh firmware đã áp dụng nó?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/devicetree/overlay-notes.html) · [www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '06-device-tree/day-31/logs/.gitkeep' </dev/null
write_file '06-device-tree/day-31/notes.md' <<'EOF'
# Nhật ký ngày 31

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Vì sao build DTBO thành công chưa chứng minh firmware đã áp dụng nó?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 31](README.md)
EOF
write_file '06-device-tree/day-31/practice.md' <<'EOF'
# Thực hành · Tạo overlay

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Build DTBO, decompile rồi cài theo hướng dẫn overlay. Sau reboot đối chiếu compatible.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```bash
make -C device-tree-overlays
dtc -I dtb -O dts device-tree-overlays/pi-lab.dtbo | grep compatible
```

**Kết quả mong đợi**  
PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '06-device-tree/day-31/source/.gitkeep' </dev/null
write_file '06-device-tree/day-31/theory.md' <<'EOF'
# Tạo overlay · Lý thuyết

Fragment nhắm vào node cha và bổ sung node con. Overlay mẫu tạo một platform device ảo.

## Từ cơ chế đến quan sát

PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Vì sao build DTBO thành công chưa chứng minh firmware đã áp dụng nó?

[docs.kernel.org](https://docs.kernel.org/devicetree/overlay-notes.html) · [www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [Thực hành](practice.md)
EOF
write_file '06-device-tree/day-31/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Tạo overlay

Tín hiệu cần kiểm tra trước tiên — PC có DTBO, Pi có node /proc/device-tree/pi-lab sau reboot.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '07-device-drivers/README.md' <<'EOF'
# Device Drivers · ngày 32–36

[Trang chủ](../README.md) · [Từ khóa](../keywords/07-device-drivers.md) · [Overlay và driver](../device-tree-overlays/README.md)

## Mục tiêu

Dùng platform driver nhận node ảo và cung cấp character device cho user space.

```mermaid
flowchart TD
    n0["Device"] --> n1["Match"] --> n2["Probe"] --> n3["Misc device"] --> n4["Ứng dụng"]
```

## Kiến thức

- [ ] bus
- [ ] match và probe
- [ ] miscdevice
- [ ] file_operations
- [ ] sysfs
- [ ] RP1

## Bài thực hành

- [32 · Driver binding](day-32/README.md) — Tìm một platform device đang bind và đọc tên driver.
- [33 · Character device](day-33/README.md) — Theo dõi read callback và thử app C với file mô phỏng trước khi dùng device thật.
- [34 · Platform driver](day-34/README.md) — Dùng driver image và overlay ngày 31. Nạp module và đọc device.
- [35 · Giao tiếp quanh RP1](day-35/README.md) — Kiểm kê controller I2C, SPI, UART và GPIO hiện có. Ghi bus chưa được bật.
- [36 · Tích hợp toàn bộ đường đọc](day-36/README.md) — Reboot, xác minh node vẫn tồn tại rồi chạy binary trong image.

## Sản phẩm

Bằng chứng probe, symlink driver và kết quả đọc /dev/pi_lab.

## Definition of Done

- [ ] Có bằng chứng từ DT, binding và application trong cùng boot.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html)
EOF
write_file '07-device-drivers/day-32/README.md' <<'EOF'
# Ngày 32 · Driver binding

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 33](../../07-device-drivers/day-33/README.md)

## Mục tiêu

Ghi cặp device và driver thật trên board.

## Kiến thức

Bus ghép device với driver theo match table. Symlink driver là bằng chứng binding. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi cặp device và driver thật trên board.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Tìm một platform device đang bind và đọc tên driver.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
for d in /sys/bus/platform/devices/*; do if [ -L "$d/driver" ]; then echo "$d"; readlink -f "$d/driver"; break; fi; done
```

**Kết quả mong đợi**  
Ghi cặp device và driver thật trên board.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Khi nào module có mặt trong lsmod nhưng thiếu symlink driver?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '07-device-drivers/day-32/logs/.gitkeep' </dev/null
write_file '07-device-drivers/day-32/notes.md' <<'EOF'
# Nhật ký ngày 32

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Khi nào module có mặt trong lsmod nhưng thiếu symlink driver?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 32](README.md)
EOF
write_file '07-device-drivers/day-32/practice.md' <<'EOF'
# Thực hành · Driver binding

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Tìm một platform device đang bind và đọc tên driver.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
for d in /sys/bus/platform/devices/*; do if [ -L "$d/driver" ]; then echo "$d"; readlink -f "$d/driver"; break; fi; done
```

**Kết quả mong đợi**  
Ghi cặp device và driver thật trên board.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi cặp device và driver thật trên board. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '07-device-drivers/day-32/source/.gitkeep' </dev/null
write_file '07-device-drivers/day-32/theory.md' <<'EOF'
# Driver binding · Lý thuyết

Bus ghép device với driver theo match table. Symlink driver là bằng chứng binding.

## Từ cơ chế đến quan sát

Ghi cặp device và driver thật trên board. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Khi nào module có mặt trong lsmod nhưng thiếu symlink driver?

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [Thực hành](practice.md)
EOF
write_file '07-device-drivers/day-32/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Driver binding

Tín hiệu cần kiểm tra trước tiên — Ghi cặp device và driver thật trên board.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '07-device-drivers/day-33/README.md' <<'EOF'
# Ngày 33 · Character device

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 34](../../07-device-drivers/day-34/README.md)

## Mục tiêu

Chương trình in pi-lab ready và kết thúc khi EOF.

## Kiến thức

miscdevice đơn giản hóa cấp minor. file_operations xác định thao tác được hỗ trợ. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Chương trình in pi-lab ready và kết thúc khi EOF.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Theo dõi read callback và thử app C với file mô phỏng trước khi dùng device thật.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```bash
make -C applications
printf 'pi-lab ready\n' >/tmp/pi-lab-test
applications/read-device /tmp/pi-lab-test
```

**Kết quả mong đợi**  
Chương trình in pi-lab ready và kết thúc khi EOF.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Điều gì xảy ra nếu read không cập nhật file offset?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '07-device-drivers/day-33/logs/.gitkeep' </dev/null
write_file '07-device-drivers/day-33/notes.md' <<'EOF'
# Nhật ký ngày 33

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Điều gì xảy ra nếu read không cập nhật file offset?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 33](README.md)
EOF
write_file '07-device-drivers/day-33/practice.md' <<'EOF'
# Thực hành · Character device

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Theo dõi read callback và thử app C với file mô phỏng trước khi dùng device thật.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```bash
make -C applications
printf 'pi-lab ready\n' >/tmp/pi-lab-test
applications/read-device /tmp/pi-lab-test
```

**Kết quả mong đợi**  
Chương trình in pi-lab ready và kết thúc khi EOF.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Chương trình in pi-lab ready và kết thúc khi EOF. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '07-device-drivers/day-33/source/.gitkeep' </dev/null
write_file '07-device-drivers/day-33/theory.md' <<'EOF'
# Character device · Lý thuyết

miscdevice đơn giản hóa cấp minor. file_operations xác định thao tác được hỗ trợ.

## Từ cơ chế đến quan sát

Chương trình in pi-lab ready và kết thúc khi EOF. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Điều gì xảy ra nếu read không cập nhật file offset?

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [Thực hành](practice.md)
EOF
write_file '07-device-drivers/day-33/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Character device

Tín hiệu cần kiểm tra trước tiên — Chương trình in pi-lab ready và kết thúc khi EOF.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '07-device-drivers/day-34/README.md' <<'EOF'
# Ngày 34 · Platform driver

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 35](../../07-device-drivers/day-35/README.md)

## Mục tiêu

Có device đã bind và dòng pi-lab ready.

## Kiến thức

of_match_table phải khớp compatible. probe đăng ký miscdevice khi node được nhận. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có device đã bind và dòng pi-lab ready.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Dùng driver image và overlay ngày 31. Nạp module và đọc device.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
modprobe pi-lab
ls -l /dev/pi_lab
cat /dev/pi_lab
ls -l /sys/bus/platform/drivers/pi-lab
```

**Kết quả mong đợi**  
Có device đã bind và dòng pi-lab ready.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Thiếu node hay lỗi probe, kiểm tra theo thứ tự nào?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '07-device-drivers/day-34/logs/.gitkeep' </dev/null
write_file '07-device-drivers/day-34/notes.md' <<'EOF'
# Nhật ký ngày 34

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Thiếu node hay lỗi probe, kiểm tra theo thứ tự nào?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 34](README.md)
EOF
write_file '07-device-drivers/day-34/practice.md' <<'EOF'
# Thực hành · Platform driver

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Dùng driver image và overlay ngày 31. Nạp module và đọc device.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
modprobe pi-lab
ls -l /dev/pi_lab
cat /dev/pi_lab
ls -l /sys/bus/platform/drivers/pi-lab
```

**Kết quả mong đợi**  
Có device đã bind và dòng pi-lab ready.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có device đã bind và dòng pi-lab ready. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '07-device-drivers/day-34/source/.gitkeep' </dev/null
write_file '07-device-drivers/day-34/theory.md' <<'EOF'
# Platform driver · Lý thuyết

of_match_table phải khớp compatible. probe đăng ký miscdevice khi node được nhận.

## Từ cơ chế đến quan sát

Có device đã bind và dòng pi-lab ready. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Thiếu node hay lỗi probe, kiểm tra theo thứ tự nào?

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [Thực hành](practice.md)
EOF
write_file '07-device-drivers/day-34/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Platform driver

Tín hiệu cần kiểm tra trước tiên — Có device đã bind và dòng pi-lab ready.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '07-device-drivers/day-35/README.md' <<'EOF'
# Ngày 35 · Giao tiếp quanh RP1

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 36](../../07-device-drivers/day-36/README.md)

## Mục tiêu

Lưu hai ví dụ controller hoặc bus, cùng giới hạn khi chưa gắn ngoại vi.

## Kiến thức

Controller, bus và peripheral có thể xuất hiện ở các vị trí khác nhau trong sysfs. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Lưu hai ví dụ controller hoặc bus, cùng giới hạn khi chưa gắn ngoại vi.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Kiểm kê controller I2C, SPI, UART và GPIO hiện có. Ghi bus chưa được bật.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
ls /sys/bus
ls /sys/class
ls /sys/bus/platform/devices | head -30
```

**Kết quả mong đợi**  
Lưu hai ví dụ controller hoặc bus, cùng giới hạn khi chưa gắn ngoại vi.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Có controller đồng nghĩa đã phát hiện sensor chưa?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '07-device-drivers/day-35/logs/.gitkeep' </dev/null
write_file '07-device-drivers/day-35/notes.md' <<'EOF'
# Nhật ký ngày 35

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Có controller đồng nghĩa đã phát hiện sensor chưa?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 35](README.md)
EOF
write_file '07-device-drivers/day-35/practice.md' <<'EOF'
# Thực hành · Giao tiếp quanh RP1

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Kiểm kê controller I2C, SPI, UART và GPIO hiện có. Ghi bus chưa được bật.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
ls /sys/bus
ls /sys/class
ls /sys/bus/platform/devices | head -30
```

**Kết quả mong đợi**  
Lưu hai ví dụ controller hoặc bus, cùng giới hạn khi chưa gắn ngoại vi.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Lưu hai ví dụ controller hoặc bus, cùng giới hạn khi chưa gắn ngoại vi. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '07-device-drivers/day-35/source/.gitkeep' </dev/null
write_file '07-device-drivers/day-35/theory.md' <<'EOF'
# Giao tiếp quanh RP1 · Lý thuyết

Controller, bus và peripheral có thể xuất hiện ở các vị trí khác nhau trong sysfs.

## Từ cơ chế đến quan sát

Lưu hai ví dụ controller hoặc bus, cùng giới hạn khi chưa gắn ngoại vi. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Có controller đồng nghĩa đã phát hiện sensor chưa?

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [Thực hành](practice.md)
EOF
write_file '07-device-drivers/day-35/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Giao tiếp quanh RP1

Tín hiệu cần kiểm tra trước tiên — Lưu hai ví dụ controller hoặc bus, cùng giới hạn khi chưa gắn ngoại vi.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '07-device-drivers/day-36/README.md' <<'EOF'
# Ngày 36 · Tích hợp toàn bộ đường đọc

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 37](../../08-debugging/day-37/README.md)

## Mục tiêu

Có bằng chứng từ DT, binding và application trong cùng boot.

## Kiến thức

Ứng dụng chỉ phụ thuộc vào ABI /dev/pi_lab. Driver chịu trách nhiệm tạo device sau probe. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có bằng chứng từ DT, binding và application trong cùng boot.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Reboot, xác minh node vẫn tồn tại rồi chạy binary trong image.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
modprobe pi-lab
/usr/bin/read-device /dev/pi_lab
dmesg | grep pi-lab
```

**Kết quả mong đợi**  
Có bằng chứng từ DT, binding và application trong cùng boot.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- App nên làm gì nếu driver khởi động muộn?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '07-device-drivers/day-36/logs/.gitkeep' </dev/null
write_file '07-device-drivers/day-36/notes.md' <<'EOF'
# Nhật ký ngày 36

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- App nên làm gì nếu driver khởi động muộn?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 36](README.md)
EOF
write_file '07-device-drivers/day-36/practice.md' <<'EOF'
# Thực hành · Tích hợp toàn bộ đường đọc

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Reboot, xác minh node vẫn tồn tại rồi chạy binary trong image.

Đối chiếu [hướng dẫn driver](../../device-tree-overlays/README.md).

```sh
modprobe pi-lab
/usr/bin/read-device /dev/pi_lab
dmesg | grep pi-lab
```

**Kết quả mong đợi**  
Có bằng chứng từ DT, binding và application trong cùng boot.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có bằng chứng từ DT, binding và application trong cùng boot. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '07-device-drivers/day-36/source/.gitkeep' </dev/null
write_file '07-device-drivers/day-36/theory.md' <<'EOF'
# Tích hợp toàn bộ đường đọc · Lý thuyết

Ứng dụng chỉ phụ thuộc vào ABI /dev/pi_lab. Driver chịu trách nhiệm tạo device sau probe.

## Từ cơ chế đến quan sát

Có bằng chứng từ DT, binding và application trong cùng boot. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
App nên làm gì nếu driver khởi động muộn?

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [Thực hành](practice.md)
EOF
write_file '07-device-drivers/day-36/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Tích hợp toàn bộ đường đọc

Tín hiệu cần kiểm tra trước tiên — Có bằng chứng từ DT, binding và application trong cùng boot.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '08-debugging/README.md' <<'EOF'
# Debugging · ngày 37–40

[Trang chủ](../README.md) · [Từ khóa](../keywords/08-debugging.md) · [Bảng đo](../benchmarks/README.md)

## Mục tiêu

Khoanh vùng lỗi và đo ảnh hưởng của đúng một thay đổi.

```mermaid
flowchart TD
    n0["Hiện tượng"] --> n1["Giả thuyết"] --> n2["Phép thử"] --> n3["Đo lại"]
```

## Kiến thức

- [ ] GDB
- [ ] journal
- [ ] dmesg
- [ ] RAM khả dụng
- [ ] boot timing

## Bài thực hành

- [37 · GDB cho user space](day-37/README.md) — Build có symbol và dừng ở main. Cài gdb trên PC nếu thiếu.
- [38 · Debug probe](day-38/README.md) — So log pi-hello với pi-lab, kiểm tra modalias của device ảo.
- [39 · Benchmark RAM](day-39/README.md) — Dừng thay đổi cấu hình, lấy năm mẫu và ghi điều kiện vào benchmarks.
- [40 · Thời gian boot](day-40/README.md) — Lấy timestamp monotonic của mẫu đầu. Lặp ba lần boot ở cùng cấu hình.

## Sản phẩm

Một lỗi tái hiện được và bảng trước/sau có điều kiện đo.

## Definition of Done

- [ ] Có ba boot ID và ba timestamp với cùng mốc chuẩn.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/)
EOF
write_file '08-debugging/day-37/README.md' <<'EOF'
# Ngày 37 · GDB cho user space

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 38](../../08-debugging/day-38/README.md)

## Mục tiêu

Có breakpoint và backtrace chỉ đến file C.

## Kiến thức

Debug symbol nối địa chỉ lệnh với dòng source. Build -O0 giúp quan sát biến rõ hơn. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có breakpoint và backtrace chỉ đến file C.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Build có symbol và dừng ở main. Cài gdb trên PC nếu thiếu.

```bash
gcc -g -O0 applications/pi-health.c -o /tmp/pi-debug
gdb -batch -ex 'break main' -ex run -ex 'info args' -ex bt --args /tmp/pi-debug 1 1
```

**Kết quả mong đợi**  
Có breakpoint và backtrace chỉ đến file C.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Khi debug target khác kiến trúc cần thêm thành phần gì?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '08-debugging/day-37/logs/.gitkeep' </dev/null
write_file '08-debugging/day-37/notes.md' <<'EOF'
# Nhật ký ngày 37

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Khi debug target khác kiến trúc cần thêm thành phần gì?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 37](README.md)
EOF
write_file '08-debugging/day-37/practice.md' <<'EOF'
# Thực hành · GDB cho user space

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Build có symbol và dừng ở main. Cài gdb trên PC nếu thiếu.

```bash
gcc -g -O0 applications/pi-health.c -o /tmp/pi-debug
gdb -batch -ex 'break main' -ex run -ex 'info args' -ex bt --args /tmp/pi-debug 1 1
```

**Kết quả mong đợi**  
Có breakpoint và backtrace chỉ đến file C.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có breakpoint và backtrace chỉ đến file C. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '08-debugging/day-37/source/.gitkeep' </dev/null
write_file '08-debugging/day-37/theory.md' <<'EOF'
# GDB cho user space · Lý thuyết

Debug symbol nối địa chỉ lệnh với dòng source. Build -O0 giúp quan sát biến rõ hơn.

## Từ cơ chế đến quan sát

Có breakpoint và backtrace chỉ đến file C. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Khi debug target khác kiến trúc cần thêm thành phần gì?

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/) · [Thực hành](practice.md)
EOF
write_file '08-debugging/day-37/troubleshooting.md' <<'EOF'
# Điều tra lỗi · GDB cho user space

Tín hiệu cần kiểm tra trước tiên — Có breakpoint và backtrace chỉ đến file C.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '08-debugging/day-38/README.md' <<'EOF'
# Ngày 38 · Debug probe

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 39](../../08-debugging/day-39/README.md)

## Mục tiêu

Ghi kết quả hoặc tra device path thực trong symlink nếu kernel đặt tên khác.

## Kiến thức

Log kernel và symlink sysfs trả lời hai câu hỏi khác nhau về việc nạp module và binding. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Ghi kết quả hoặc tra device path thực trong symlink nếu kernel đặt tên khác.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

So log pi-hello với pi-lab, kiểm tra modalias của device ảo.

```sh
dmesg | grep -E 'pi-hello|pi-lab'
ls -l /sys/bus/platform/drivers/pi-lab
cat /sys/bus/platform/devices/pi-lab/modalias
```

**Kết quả mong đợi**  
Ghi kết quả hoặc tra device path thực trong symlink nếu kernel đặt tên khác.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Cách phân biệt lỗi match với lỗi trả về từ probe?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '08-debugging/day-38/logs/.gitkeep' </dev/null
write_file '08-debugging/day-38/notes.md' <<'EOF'
# Nhật ký ngày 38

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Cách phân biệt lỗi match với lỗi trả về từ probe?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 38](README.md)
EOF
write_file '08-debugging/day-38/practice.md' <<'EOF'
# Thực hành · Debug probe

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

So log pi-hello với pi-lab, kiểm tra modalias của device ảo.

```sh
dmesg | grep -E 'pi-hello|pi-lab'
ls -l /sys/bus/platform/drivers/pi-lab
cat /sys/bus/platform/devices/pi-lab/modalias
```

**Kết quả mong đợi**  
Ghi kết quả hoặc tra device path thực trong symlink nếu kernel đặt tên khác.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Ghi kết quả hoặc tra device path thực trong symlink nếu kernel đặt tên khác. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '08-debugging/day-38/source/.gitkeep' </dev/null
write_file '08-debugging/day-38/theory.md' <<'EOF'
# Debug probe · Lý thuyết

Log kernel và symlink sysfs trả lời hai câu hỏi khác nhau về việc nạp module và binding.

## Từ cơ chế đến quan sát

Ghi kết quả hoặc tra device path thực trong symlink nếu kernel đặt tên khác. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Cách phân biệt lỗi match với lỗi trả về từ probe?

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/) · [Thực hành](practice.md)
EOF
write_file '08-debugging/day-38/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Debug probe

Tín hiệu cần kiểm tra trước tiên — Ghi kết quả hoặc tra device path thực trong symlink nếu kernel đặt tên khác.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '08-debugging/day-39/README.md' <<'EOF'
# Ngày 39 · Benchmark RAM

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 40](../../08-debugging/day-40/README.md)

## Mục tiêu

Có năm giá trị, đơn vị KiB và median tính từ chuỗi đã sắp tăng.

## Kiến thức

MemAvailable là ước lượng tại thời điểm lấy mẫu. So sánh cần cùng workload. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có năm giá trị, đơn vị KiB và median tính từ chuỗi đã sắp tăng.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Dừng thay đổi cấu hình, lấy năm mẫu và ghi điều kiện vào benchmarks.

```sh
pi-health 2 5
cat /proc/loadavg
```

**Kết quả mong đợi**  
Có năm giá trị, đơn vị KiB và median tính từ chuỗi đã sắp tăng.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Vì sao boot vừa xong có thể lệch so với sau 60 giây?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '08-debugging/day-39/logs/.gitkeep' </dev/null
write_file '08-debugging/day-39/notes.md' <<'EOF'
# Nhật ký ngày 39

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Vì sao boot vừa xong có thể lệch so với sau 60 giây?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 39](README.md)
EOF
write_file '08-debugging/day-39/practice.md' <<'EOF'
# Thực hành · Benchmark RAM

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Dừng thay đổi cấu hình, lấy năm mẫu và ghi điều kiện vào benchmarks.

```sh
pi-health 2 5
cat /proc/loadavg
```

**Kết quả mong đợi**  
Có năm giá trị, đơn vị KiB và median tính từ chuỗi đã sắp tăng.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có năm giá trị, đơn vị KiB và median tính từ chuỗi đã sắp tăng. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '08-debugging/day-39/source/.gitkeep' </dev/null
write_file '08-debugging/day-39/theory.md' <<'EOF'
# Benchmark RAM · Lý thuyết

MemAvailable là ước lượng tại thời điểm lấy mẫu. So sánh cần cùng workload.

## Từ cơ chế đến quan sát

Có năm giá trị, đơn vị KiB và median tính từ chuỗi đã sắp tăng. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Vì sao boot vừa xong có thể lệch so với sau 60 giây?

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/) · [Thực hành](practice.md)
EOF
write_file '08-debugging/day-39/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Benchmark RAM

Tín hiệu cần kiểm tra trước tiên — Có năm giá trị, đơn vị KiB và median tính từ chuỗi đã sắp tăng.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '08-debugging/day-40/README.md' <<'EOF'
# Ngày 40 · Thời gian boot

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 41](../../09-ab-update/day-41/README.md)

## Mục tiêu

Có ba boot ID và ba timestamp với cùng mốc chuẩn.

## Kiến thức

Mốc kernel bắt đầu và thời điểm app sẵn sàng đo hai khoảng khác nhau. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có ba boot ID và ba timestamp với cùng mốc chuẩn.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Lấy timestamp monotonic của mẫu đầu. Lặp ba lần boot ở cùng cấu hình.

```sh
journalctl -b -u pi-health -o short-monotonic --no-pager | head -12
cat /proc/sys/kernel/random/boot_id
```

**Kết quả mong đợi**  
Có ba boot ID và ba timestamp với cùng mốc chuẩn.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Firmware có được tính trong phép đo journal này không?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '08-debugging/day-40/logs/.gitkeep' </dev/null
write_file '08-debugging/day-40/notes.md' <<'EOF'
# Nhật ký ngày 40

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Firmware có được tính trong phép đo journal này không?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 40](README.md)
EOF
write_file '08-debugging/day-40/practice.md' <<'EOF'
# Thực hành · Thời gian boot

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Lấy timestamp monotonic của mẫu đầu. Lặp ba lần boot ở cùng cấu hình.

```sh
journalctl -b -u pi-health -o short-monotonic --no-pager | head -12
cat /proc/sys/kernel/random/boot_id
```

**Kết quả mong đợi**  
Có ba boot ID và ba timestamp với cùng mốc chuẩn.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có ba boot ID và ba timestamp với cùng mốc chuẩn. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '08-debugging/day-40/source/.gitkeep' </dev/null
write_file '08-debugging/day-40/theory.md' <<'EOF'
# Thời gian boot · Lý thuyết

Mốc kernel bắt đầu và thời điểm app sẵn sàng đo hai khoảng khác nhau.

## Từ cơ chế đến quan sát

Có ba boot ID và ba timestamp với cùng mốc chuẩn. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Firmware có được tính trong phép đo journal này không?

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/) · [Thực hành](practice.md)
EOF
write_file '08-debugging/day-40/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Thời gian boot

Tín hiệu cần kiểm tra trước tiên — Có ba boot ID và ba timestamp với cùng mốc chuẩn.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '09-ab-update/README.md' <<'EOF'
# A/B Update · ngày 41–45

[Trang chủ](../README.md) · [Từ khóa](../keywords/09-ab-update.md) · [Runbook A/B](runbook.md)

## Mục tiêu

Kiểm chứng rollback khi Linux đã boot nhưng sampler lỗi.

```mermaid
flowchart TD
    n0["A ổn định"] --> n1["Thử B"] --> n2["Kiểm tra mẫu"] --> n3["Quyết định"]
```

## Kiến thức

- [ ] slot A và B
- [ ] tryboot
- [ ] health check
- [ ] persistent data
- [ ] rollback
- [ ] signed bundle

## Bài thực hành

- [41 · Thiết kế slot](day-41/README.md) — Đọc runbook A/B, vẽ layout và kiểm tra thiết bị hiện tại trước khi tạo image thử nghiệm.
- [42 · Update vào slot rảnh](day-42/README.md) — Thực hiện mục chuẩn bị trong runbook, thử script mô phỏng trên PC trước.
- [43 · Kiểm tra ứng dụng và rollback](day-43/README.md) — Thực hiện nhánh lỗi trong runbook. So sánh trace mô phỏng dưới đây với log board.
- [44 · Fault injection](day-44/README.md) — Chạy ma trận trong runbook, thu log từ /data của bản thử nghiệm và kiểm tra checksum.
- [45 · Đóng gói portfolio](day-45/README.md) — Chạy link checker, xem lịch sử, cập nhật benchmark và viết giới hạn demo.

## Sản phẩm

Hai boot ID, log lỗi B, log A phục hồi, checksum và thời gian đo.

## Definition of Done

- [ ] README liên kết log thật, bảng đo có đơn vị và ghi rõ các thử nghiệm còn thiếu.
- [ ] Có bằng chứng cho từng ngày và ghi rõ bước nào mới chạy trên PC.
- [ ] Một người khác có thể làm lại từ commit và hướng dẫn đã ghi.

## Tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html)
EOF
write_file '09-ab-update/day-41/README.md' <<'EOF'
# Ngày 41 · Thiết kế slot

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 42](../../09-ab-update/day-42/README.md)

## Mục tiêu

Có sơ đồ p1 đến p4, điều kiện rollback và kế hoạch phục hồi bằng thẻ tốt.

## Kiến thức

Root A, Root B cần tách riêng. Data lưu ngoài hai root và firmware có thể dùng chung ở lab. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có sơ đồ p1 đến p4, điều kiện rollback và kế hoạch phục hồi bằng thẻ tốt.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Đọc runbook A/B, vẽ layout và kiểm tra thiết bị hiện tại trước khi tạo image thử nghiệm.

Xem [runbook A/B](../runbook.md).

```sh
findmnt /
cat /proc/partitions
cat /proc/cmdline
```

**Kết quả mong đợi**  
Có sơ đồ p1 đến p4, điều kiện rollback và kế hoạch phục hồi bằng thẻ tốt.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Điều gì xảy ra nếu B cần một kernel ABI mới?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '09-ab-update/day-41/logs/.gitkeep' </dev/null
write_file '09-ab-update/day-41/notes.md' <<'EOF'
# Nhật ký ngày 41

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Điều gì xảy ra nếu B cần một kernel ABI mới?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 41](README.md)
EOF
write_file '09-ab-update/day-41/practice.md' <<'EOF'
# Thực hành · Thiết kế slot

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Đọc runbook A/B, vẽ layout và kiểm tra thiết bị hiện tại trước khi tạo image thử nghiệm.

Xem [runbook A/B](../runbook.md).

```sh
findmnt /
cat /proc/partitions
cat /proc/cmdline
```

**Kết quả mong đợi**  
Có sơ đồ p1 đến p4, điều kiện rollback và kế hoạch phục hồi bằng thẻ tốt.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có sơ đồ p1 đến p4, điều kiện rollback và kế hoạch phục hồi bằng thẻ tốt. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '09-ab-update/day-41/source/.gitkeep' </dev/null
write_file '09-ab-update/day-41/theory.md' <<'EOF'
# Thiết kế slot · Lý thuyết

Root A, Root B cần tách riêng. Data lưu ngoài hai root và firmware có thể dùng chung ở lab.

## Từ cơ chế đến quan sát

Có sơ đồ p1 đến p4, điều kiện rollback và kế hoạch phục hồi bằng thẻ tốt. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Điều gì xảy ra nếu B cần một kernel ABI mới?

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html) · [Thực hành](practice.md)
EOF
write_file '09-ab-update/day-41/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Thiết kế slot

Tín hiệu cần kiểm tra trước tiên — Có sơ đồ p1 đến p4, điều kiện rollback và kế hoạch phục hồi bằng thẻ tốt.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '09-ab-update/day-42/README.md' <<'EOF'
# Ngày 42 · Update vào slot rảnh

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 43](../../09-ab-update/day-43/README.md)

## Mục tiêu

Mô phỏng giữ B, lab thật ghi được artifact đúng slot khi đủ điều kiện.

## Kiến thức

Cài B khi A đang chạy để giữ đường boot mặc định. Kiểm tra hash trước khi ghi. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Mô phỏng giữ B, lab thật ghi được artifact đúng slot khi đủ điều kiện.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Thực hiện mục chuẩn bị trong runbook, thử script mô phỏng trên PC trước.

Xem [runbook A/B](../runbook.md).

```bash
bash scripts/simulate-ab.sh pass
```

**Kết quả mong đợi**  
Mô phỏng giữ B, lab thật ghi được artifact đúng slot khi đủ điều kiện.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Checksum khác chữ ký của nhà phát hành ở đâu?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '09-ab-update/day-42/logs/.gitkeep' </dev/null
write_file '09-ab-update/day-42/notes.md' <<'EOF'
# Nhật ký ngày 42

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Checksum khác chữ ký của nhà phát hành ở đâu?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 42](README.md)
EOF
write_file '09-ab-update/day-42/practice.md' <<'EOF'
# Thực hành · Update vào slot rảnh

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Thực hiện mục chuẩn bị trong runbook, thử script mô phỏng trên PC trước.

Xem [runbook A/B](../runbook.md).

```bash
bash scripts/simulate-ab.sh pass
```

**Kết quả mong đợi**  
Mô phỏng giữ B, lab thật ghi được artifact đúng slot khi đủ điều kiện.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Mô phỏng giữ B, lab thật ghi được artifact đúng slot khi đủ điều kiện. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '09-ab-update/day-42/source/.gitkeep' </dev/null
write_file '09-ab-update/day-42/theory.md' <<'EOF'
# Update vào slot rảnh · Lý thuyết

Cài B khi A đang chạy để giữ đường boot mặc định. Kiểm tra hash trước khi ghi.

## Từ cơ chế đến quan sát

Mô phỏng giữ B, lab thật ghi được artifact đúng slot khi đủ điều kiện. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Checksum khác chữ ký của nhà phát hành ở đâu?

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html) · [Thực hành](practice.md)
EOF
write_file '09-ab-update/day-42/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Update vào slot rảnh

Tín hiệu cần kiểm tra trước tiên — Mô phỏng giữ B, lab thật ghi được artifact đúng slot khi đủ điều kiện.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '09-ab-update/day-43/README.md' <<'EOF'
# Ngày 43 · Kiểm tra ứng dụng và rollback

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 44](../../09-ab-update/day-44/README.md)

## Mục tiêu

Mô phỏng trở về A. Chỉ đánh dấu board đạt khi có log boot B và boot A sau đó.

## Kiến thức

Dịch vụ có thể active nhưng chưa ghi được mẫu. Dùng mẫu mới thuộc boot hiện tại làm tín hiệu. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Mô phỏng trở về A. Chỉ đánh dấu board đạt khi có log boot B và boot A sau đó.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Thực hiện nhánh lỗi trong runbook. So sánh trace mô phỏng dưới đây với log board.

Xem [runbook A/B](../runbook.md).

```bash
bash scripts/simulate-ab.sh fail
```

**Kết quả mong đợi**  
Mô phỏng trở về A. Chỉ đánh dấu board đạt khi có log boot B và boot A sau đó.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Nếu kernel treo trước PID 1 thì ai kích hoạt reboot?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '09-ab-update/day-43/logs/.gitkeep' </dev/null
write_file '09-ab-update/day-43/notes.md' <<'EOF'
# Nhật ký ngày 43

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Nếu kernel treo trước PID 1 thì ai kích hoạt reboot?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 43](README.md)
EOF
write_file '09-ab-update/day-43/practice.md' <<'EOF'
# Thực hành · Kiểm tra ứng dụng và rollback

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Thực hiện nhánh lỗi trong runbook. So sánh trace mô phỏng dưới đây với log board.

Xem [runbook A/B](../runbook.md).

```bash
bash scripts/simulate-ab.sh fail
```

**Kết quả mong đợi**  
Mô phỏng trở về A. Chỉ đánh dấu board đạt khi có log boot B và boot A sau đó.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Mô phỏng trở về A. Chỉ đánh dấu board đạt khi có log boot B và boot A sau đó. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '09-ab-update/day-43/source/.gitkeep' </dev/null
write_file '09-ab-update/day-43/theory.md' <<'EOF'
# Kiểm tra ứng dụng và rollback · Lý thuyết

Dịch vụ có thể active nhưng chưa ghi được mẫu. Dùng mẫu mới thuộc boot hiện tại làm tín hiệu.

## Từ cơ chế đến quan sát

Mô phỏng trở về A. Chỉ đánh dấu board đạt khi có log boot B và boot A sau đó. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Nếu kernel treo trước PID 1 thì ai kích hoạt reboot?

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html) · [Thực hành](practice.md)
EOF
write_file '09-ab-update/day-43/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Kiểm tra ứng dụng và rollback

Tín hiệu cần kiểm tra trước tiên — Mô phỏng trở về A. Chỉ đánh dấu board đạt khi có log boot B và boot A sau đó.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '09-ab-update/day-44/README.md' <<'EOF'
# Ngày 44 · Fault injection

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Ngày 45](../../09-ab-update/day-45/README.md)

## Mục tiêu

Có đường lỗi, boot ID khác nhau, root sau rollback và dữ liệu đúng.

## Kiến thức

Mỗi lượt chỉ thay một điều kiện và giữ baseline độc lập. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] Có đường lỗi, boot ID khác nhau, root sau rollback và dữ liệu đúng.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**Pi 5 · console của image lab, dùng root khi cần**

Chạy ma trận trong runbook, thu log từ /data của bản thử nghiệm và kiểm tra checksum.

Xem [runbook A/B](../runbook.md).

```sh
findmnt /data
cat /data/boot-*.log
sha256sum -c /data/baseline.sha256
```

**Kết quả mong đợi**  
Có đường lỗi, boot ID khác nhau, root sau rollback và dữ liệu đúng.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Thiếu log B thì có thể khẳng định đã rollback không?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '09-ab-update/day-44/logs/.gitkeep' </dev/null
write_file '09-ab-update/day-44/notes.md' <<'EOF'
# Nhật ký ngày 44

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Thiếu log B thì có thể khẳng định đã rollback không?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 44](README.md)
EOF
write_file '09-ab-update/day-44/practice.md' <<'EOF'
# Thực hành · Fault injection

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**Pi 5 · console của image lab, dùng root khi cần**

Chạy ma trận trong runbook, thu log từ /data của bản thử nghiệm và kiểm tra checksum.

Xem [runbook A/B](../runbook.md).

```sh
findmnt /data
cat /data/boot-*.log
sha256sum -c /data/baseline.sha256
```

**Kết quả mong đợi**  
Có đường lỗi, boot ID khác nhau, root sau rollback và dữ liệu đúng.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Có đường lỗi, boot ID khác nhau, root sau rollback và dữ liệu đúng. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '09-ab-update/day-44/source/.gitkeep' </dev/null
write_file '09-ab-update/day-44/theory.md' <<'EOF'
# Fault injection · Lý thuyết

Mỗi lượt chỉ thay một điều kiện và giữ baseline độc lập.

## Từ cơ chế đến quan sát

Có đường lỗi, boot ID khác nhau, root sau rollback và dữ liệu đúng. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Thiếu log B thì có thể khẳng định đã rollback không?

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html) · [Thực hành](practice.md)
EOF
write_file '09-ab-update/day-44/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Fault injection

Tín hiệu cần kiểm tra trước tiên — Có đường lỗi, boot ID khác nhau, root sau rollback và dữ liệu đúng.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '09-ab-update/day-45/README.md' <<'EOF'
# Ngày 45 · Đóng gói portfolio

[Giai đoạn](../README.md) · [Tiến độ](../../PROGRESS.md) · [Tổng kết](../../benchmarks/README.md)

## Mục tiêu

README liên kết log thật, bảng đo có đơn vị và ghi rõ các thử nghiệm còn thiếu.

## Kiến thức

Một kết quả có giá trị khi có thể lần về revision, cấu hình và phép đo. [Đọc lý thuyết](theory.md)

## Checklist

- [ ] README liên kết log thật, bảng đo có đơn vị và ghi rõ các thử nghiệm còn thiếu.
- [ ] Ghi phiên bản và output thật vào logs/.
- [ ] Trả lời câu hỏi, sửa PROGRESS.md và commit trong ngày.

## Thực hành

**PC · Ubuntu, từ thư mục gốc repo**

Chạy link checker, xem lịch sử, cập nhật benchmark và viết giới hạn demo.

Xem [runbook A/B](../runbook.md).

```bash
python3 scripts/check-links.py
git log -5 --oneline
git status --short
```

**Kết quả mong đợi**  
README liên kết log thật, bảng đo có đơn vị và ghi rõ các thử nghiệm còn thiếu.

[Quy trình thử](practice.md) · [Lỗi](troubleshooting.md) · [Ghi chú](notes.md)

## Tự kiểm tra

- Bạn có thể giải thích một lần boot lỗi chỉ bằng log đã commit không?
- Nếu làm lại trên máy sạch, bạn cần khôi phục file hoặc cấu hình nào?

## Tài liệu tham khảo

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html)

## Nhật ký

Dự kiến 3–4 giờ. Thực tế ___ phút, chờ build ___ phút. Tự đánh giá ___/5. 1 = cần hướng dẫn, 3 = tự làm lại, 5 = giải thích và debug được.
EOF
write_file '09-ab-update/day-45/logs/.gitkeep' </dev/null
write_file '09-ab-update/day-45/notes.md' <<'EOF'
# Nhật ký ngày 45

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Bạn có thể giải thích một lần boot lỗi chỉ bằng log đã commit không?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 45](README.md)
EOF
write_file '09-ab-update/day-45/practice.md' <<'EOF'
# Thực hành · Đóng gói portfolio

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Chạy link checker, xem lịch sử, cập nhật benchmark và viết giới hạn demo.

Xem [runbook A/B](../runbook.md).

```bash
python3 scripts/check-links.py
git log -5 --oneline
git status --short
```

**Kết quả mong đợi**  
README liên kết log thật, bảng đo có đơn vị và ghi rõ các thử nghiệm còn thiếu.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | README liên kết log thật, bảng đo có đơn vị và ghi rõ các thử nghiệm còn thiếu. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file '09-ab-update/day-45/source/.gitkeep' </dev/null
write_file '09-ab-update/day-45/theory.md' <<'EOF'
# Đóng gói portfolio · Lý thuyết

Một kết quả có giá trị khi có thể lần về revision, cấu hình và phép đo.

## Từ cơ chế đến quan sát

README liên kết log thật, bảng đo có đơn vị và ghi rõ các thử nghiệm còn thiếu. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Bạn có thể giải thích một lần boot lỗi chỉ bằng log đã commit không?

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html) · [Thực hành](practice.md)
EOF
write_file '09-ab-update/day-45/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Đóng gói portfolio

Tín hiệu cần kiểm tra trước tiên — README liên kết log thật, bảng đo có đơn vị và ghi rõ các thử nghiệm còn thiếu.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file '09-ab-update/runbook.md' <<'EOF'
# Runbook · thử rollback trên Pi 5

[Luồng quyết định](../diagrams/ab-update.md) · [Mẫu đo](../benchmarks/README.md)

## A. Diễn tập trên PC

```bash
bash scripts/simulate-ab.sh pass
bash scripts/simulate-ab.sh fail
```

Mong đợi nhánh pass chọn B, nhánh fail chọn A. Cả hai có checksum OK. Script chỉ mô phỏng trạng thái bằng file tạm trên PC.

## B. Thực hành trên board với lab A/B hiện có

Dùng bộ [pi5-yocto-lab trong repo của bạn](https://github.com/VChuong06/yocto/tree/main/pi5-yocto-lab) cho bài thực tế. [Hướng dẫn flash và chuẩn bị B](https://github.com/VChuong06/yocto/blob/main/pi5-yocto-lab/docs/07-ab-update-project.md). Checkout này là phụ thuộc cho phần board. Tách terminal, build directory và layer của lab cũ với workspace ~/pi5-work của 40 ngày đầu. Khi clone repo vào thư mục khác, điều chỉnh đường dẫn theo hướng dẫn của lab cũ.

1. **PC** · Xác nhận đúng revision và kiểm tra có các recipe pi-ab-image, pi-ab-bad-image cùng file pi-lab-ab.wks. Dùng setup của lab cũ trong workspace riêng. Nếu tên thay đổi, đối chiếu revision trước khi flash.
2. **PC** · Build A và bản B lỗi theo lab. Giữ nguyên kernel và modules ABI. Ghi Wic A vào thẻ thử riêng, chuyển B dạng rootfs ext4 qua USB. So lại bảng phân vùng trên Pi trước khi ghi vào slot rảnh.
3. **Pi** · Xác nhận p1 là FAT dùng chung, p2 là A hiện chạy, p3 rảnh và đủ lớn, p4 đã mount tại /data. Thẻ đơn từ ngày 29 cần thay bằng thẻ A/B. Ghi file mẫu, hash và lưu log khởi điểm.

```sh
findmnt /
findmnt /data
cat /proc/partitions
cat /proc/cmdline
cat /proc/sys/kernel/random/boot_id
```

4. **Pi** · Thực hiện các bước ghi B và đặt tryboot.txt trong bài 07 của lab cũ. Kiểm tra p1 có config.txt mặc định trỏ về A, alternate cmdline trỏ p3, systemd service kiểm tra mẫu phải chạy cả khi app lỗi. Đọc lại file trước khi reboot. Cách tryboot phụ thuộc EEPROM, **cần kiểm tra lại với phiên bản [Scarthgap]** và [firmware Pi](https://www.raspberrypi.com/documentation/computers/config_txt.html). Bài này dùng chung boot partition, phân biệt với cơ chế chọn hai boot partition bằng tryboot_a_b.
5. **Pi** · Ghi thời điểm bắt đầu trên đồng hồ ngoài, chạy lệnh trial từ A khi đã chuẩn bị xong. Với reboot argument cần kiểm tra phiên bản systemd trên board.

```sh
systemctl reboot '0 tryboot'
```

6. B lỗi có chu kỳ 0. Health check phải thấy thiếu mẫu của boot hiện tại, ghi lý do lên p4, sync và yêu cầu reboot thường. Sau khi A trở lại, chốt thời gian lúc thấy mẫu đầu tiên. Ghi rõ độ trễ do đăng nhập nếu đo thủ công. Thu bằng chứng trên **Pi**:

```sh
findmnt /
cat /data/boot-*.log
sha256sum -c /data/baseline.sha256
journalctl -b -u pi-health -n 5 --no-pager
```

| Kịch bản | Kết quả cần thấy | Trạng thái ban đầu |
|---|---|---|
| A ổn định | Mẫu hợp lệ trên p2 | Chưa thử |
| B lỗi dịch vụ | Boot ID B trên p3, sample-missing | Chưa thử |
| Quay về A | Boot ID mới trên p2, sample-ok, checksum OK | Chưa thử |
| B tốt | Xác nhận slot tốt và reboot thường giữ B | Mở rộng, cần triển khai commit trên board |

Nếu chỉ thấy A, kết quả là chưa đủ bằng chứng. Nếu B treo trước PID 1, thử boot thường từ thẻ dự phòng và phân tích log console. Cơ chế phục hồi lỗi sớm cần watchdog độc lập. Một phép thử A/B dùng chung kernel chưa kiểm chứng cập nhật kernel. Khi chuyển sang [RAUC](https://rauc.readthedocs.io/en/latest/integration.html), bổ sung xác minh chữ ký và boot backend phù hợp.

Mẫu CV sau khi có log thật: “Built a Raspberry Pi 5 rootfs A/B prototype with Yocto. Verified automatic rollback after a service failure in [x/y] trials, with [median] seconds to recovery and a matching persistent-data checksum.”
EOF
write_file 'PROGRESS.md' <<'EOF'
# Tiến độ 45 ngày

[Trang chủ](README.md) · [Lộ trình](roadmap/daily.md)

Trạng thái dùng `Chưa học`, `Đang học`, `Bị chặn` hoặc `Đã xong`. Ngày dùng YYYY-MM-DD. Sau khi sửa bảng, chạy `bash scripts/update-progress.sh`. Gắn link log ở cột ghi chú.

| Ngày | Bài | Trạng thái | Ngày hoàn thành | Ghi chú |
|---|---|---|---|---|
| 01 | [Kiểm kê hệ thống](01-embedded-linux/day-01/README.md) | Chưa học | | |
| 02 | [Filesystem và mount](01-embedded-linux/day-02/README.md) | Chưa học | | |
| 03 | [System call và lỗi](01-embedded-linux/day-03/README.md) | Chưa học | | |
| 04 | [ELF và cross-compilation](01-embedded-linux/day-04/README.md) | Chưa học | | |
| 05 | [Service và journal](01-embedded-linux/day-05/README.md) | Chưa học | | |
| 06 | [Chọn BSP và chuẩn bị host](02-yocto-fundamentals/day-06/README.md) | Chưa học | | |
| 07 | [Build đầu tiên](02-yocto-fundamentals/day-07/README.md) | Chưa học | | |
| 08 | [Deploy và boot](02-yocto-fundamentals/day-08/README.md) | Chưa học | | |
| 09 | [BitBake task](02-yocto-fundamentals/day-09/README.md) | Chưa học | | |
| 10 | [Biến và override](02-yocto-fundamentals/day-10/README.md) | Chưa học | | |
| 11 | [Layer discovery](02-yocto-fundamentals/day-11/README.md) | Chưa học | | |
| 12 | [Recipe ứng dụng](02-yocto-fundamentals/day-12/README.md) | Chưa học | | |
| 13 | [Append và patch](03-advanced-yocto/day-13/README.md) | Chưa học | | |
| 14 | [Class và include](03-advanced-yocto/day-14/README.md) | Chưa học | | |
| 15 | [Image riêng](03-advanced-yocto/day-15/README.md) | Chưa học | | |
| 16 | [Distro policy](03-advanced-yocto/day-16/README.md) | Chưa học | | |
| 17 | [SDK và devtool](03-advanced-yocto/day-17/README.md) | Chưa học | | |
| 18 | [Wic và partition](03-advanced-yocto/day-18/README.md) | Chưa học | | |
| 19 | [Boot ROM và EEPROM](04-bootloader/day-19/README.md) | Chưa học | | |
| 20 | [Kernel command line](04-bootloader/day-20/README.md) | Chưa học | | |
| 21 | [U-Boot và Pi 5](04-bootloader/day-21/README.md) | Chưa học | | |
| 22 | [Rootfs và dữ liệu bền vững](04-bootloader/day-22/README.md) | Chưa học | | |
| 23 | [Khoanh vùng lỗi boot](04-bootloader/day-23/README.md) | Chưa học | | |
| 24 | [Kiến trúc kernel](05-linux-kernel/day-24/README.md) | Chưa học | | |
| 25 | [Source tree](05-linux-kernel/day-25/README.md) | Chưa học | | |
| 26 | [Kconfig và Kbuild](05-linux-kernel/day-26/README.md) | Chưa học | | |
| 27 | [Module đầu tiên](05-linux-kernel/day-27/README.md) | Chưa học | | |
| 28 | [Kernel memory và context](05-linux-kernel/day-28/README.md) | Chưa học | | |
| 29 | [Tích hợp module vào image](05-linux-kernel/day-29/README.md) | Chưa học | | |
| 30 | [Đọc Device Tree](06-device-tree/day-30/README.md) | Chưa học | | |
| 31 | [Tạo overlay](06-device-tree/day-31/README.md) | Chưa học | | |
| 32 | [Driver binding](07-device-drivers/day-32/README.md) | Chưa học | | |
| 33 | [Character device](07-device-drivers/day-33/README.md) | Chưa học | | |
| 34 | [Platform driver](07-device-drivers/day-34/README.md) | Chưa học | | |
| 35 | [Giao tiếp quanh RP1](07-device-drivers/day-35/README.md) | Chưa học | | |
| 36 | [Tích hợp toàn bộ đường đọc](07-device-drivers/day-36/README.md) | Chưa học | | |
| 37 | [GDB cho user space](08-debugging/day-37/README.md) | Chưa học | | |
| 38 | [Debug probe](08-debugging/day-38/README.md) | Chưa học | | |
| 39 | [Benchmark RAM](08-debugging/day-39/README.md) | Chưa học | | |
| 40 | [Thời gian boot](08-debugging/day-40/README.md) | Chưa học | | |
| 41 | [Thiết kế slot](09-ab-update/day-41/README.md) | Chưa học | | |
| 42 | [Update vào slot rảnh](09-ab-update/day-42/README.md) | Chưa học | | |
| 43 | [Kiểm tra ứng dụng và rollback](09-ab-update/day-43/README.md) | Chưa học | | |
| 44 | [Fault injection](09-ab-update/day-44/README.md) | Chưa học | | |
| 45 | [Đóng gói portfolio](09-ab-update/day-45/README.md) | Chưa học | | |
EOF
write_file 'README.md' <<'EOF'
# yocto · Embedded Linux trên Raspberry Pi 5

![Tiến độ](https://img.shields.io/badge/roadmap-0%2F45-blue)

**45 ngày · 3–4 giờ/ngày · Raspberry Pi 5 8 GB · Ubuntu 22.04/24.04 x86_64, RAM 12 GB · Yocto 5.0 Scarthgap**

Mục tiêu của mình là ứng tuyển Embedded Linux / BSP Engineer Fresher. Mình sẽ build image từ source, đưa ứng dụng C và driver vào image, rồi đo khả năng phục hồi khi bản cập nhật làm hỏng dịch vụ. Mỗi kết quả được gắn với commit và log thực hành.

## Mục lục

[Theo giai đoạn](roadmap/README.md) · [45 bài](roadmap/daily.md) · [Tiến độ](PROGRESS.md) · [Chuẩn bị build](roadmap/build.md) · [Từ khóa](keywords/README.md) · [Lệnh nhanh](cheatsheets/README.md) · [Lỗi](troubleshooting/README.md) · [Sơ đồ](diagrams/README.md) · [Số đo](benchmarks/README.md) · [Template](templates/day-XX/README.md)

| Giai đoạn | Ngày | Sản phẩm |
|---|---|---|
| [Embedded Linux](01-embedded-linux/README.md) | 01–05 | Log có ba mẫu, một lần nhập sai và trạng thái transient unit. |
| [Yocto Fundamentals](02-yocto-fundamentals/README.md) | 06–12 | Commit của hai upstream, manifest image, log aarch64 và file trong package. |
| [Advanced Yocto](03-advanced-yocto/README.md) | 13–18 | Image có app, service và bản ghi cấu hình kèm sơ đồ phân vùng. |
| [Bootloader](04-bootloader/README.md) | 19–23 | Một bảng nối từng bước boot với bằng chứng và nguồn log. |
| [Linux Kernel](05-linux-kernel/README.md) | 24–29 | Kernel release, package module và hai dòng log nạp/gỡ. |
| [Device Tree](06-device-tree/README.md) | 30–31 | Source overlay, bản decompile và thuộc tính thực tế từ board. |
| [Device Drivers](07-device-drivers/README.md) | 32–36 | Bằng chứng probe, symlink driver và kết quả đọc /dev/pi_lab. |
| [Debugging](08-debugging/README.md) | 37–40 | Một lỗi tái hiện được và bảng trước/sau có điều kiện đo. |
| [A/B Update](09-ab-update/README.md) | 41–45 | Hai boot ID, log lỗi B, log A phục hồi, checksum và thời gian đo. |

## Bắt đầu

Trên PC, tại thư mục gốc repo đã giải nén hoặc clone. Dùng một commit riêng cho mỗi buổi. Nếu vừa giải nén vào thư mục mới, khởi tạo Git bằng `git init -b main`. Khi đã có checkout, giữ nguyên lịch sử của checkout.

```bash
cd 01-embedded-linux/day-01
cat README.md
cd ../..
make -C applications
./applications/pi-health 1 3
python3 scripts/check-links.py
```

## Cách ghi lại một ngày

1. Đọc theory.md, chạy practice.md theo nhãn PC, BB hoặc Pi. BB là terminal PC đã source môi trường build.
2. Lưu thử nghiệm của ngày trong source/ và log đã lọc vào logs/. Ghi lại cả lần thất bại, điều đã thử và nguyên nhân kiểm chứng được.
3. Cập nhật PROGRESS.md, chạy lệnh dưới đây rồi kiểm tra diff. Tối thiểu một commit mỗi ngày, kể cả khi còn lỗi. Ví dụ cho ngày 07 sau khi đã thêm ghi chú:

```bash
bash scripts/update-progress.sh
git add PROGRESS.md README.md 02-yocto-fundamentals/day-07
git diff --cached --stat
git commit -m "docs(day-07): add first yocto build notes"
```

Quy ước `type(scope): mô tả`. Dùng docs, feat, fix, test hoặc ci. Đặt thư mục kebab-case và số ngày hai chữ số. Giữ build, cache, image và thông tin xác thực ở ngoài Git.

## Bản đồ mã nguồn

[Ứng dụng](applications/README.md) · [Modules](kernel-modules/README.md) · [Overlay](device-tree-overlays/README.md) · [Layer](meta-custom/README.md) · [A/B](09-ab-update/runbook.md) · [Ảnh](images/README.md)

Các ô tiến độ khởi đầu ở 0/45. Ghi riêng kết quả mô phỏng và kết quả trên Pi. Gắn link tới bằng chứng vào bảng benchmark trước khi viết CV.
EOF
write_file 'applications/Makefile' <<'EOF'
CC ?= cc
CFLAGS ?= -O2 -Wall -Wextra
.PHONY: all clean
all: pi-health read-device
pi-health read-device: %: %.c
	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LDLIBS)
clean:
	$(RM) pi-health read-device
EOF
write_file 'applications/README.md' <<'EOF'
# C trên Linux

PC từ root repo, chạy `make -C applications`. Cú pháp `pi-health [giây [số-mẫu]]`. Nếu bỏ số mẫu, app chạy liên tục. `read-device` mặc định đọc /dev/pi_lab, hoặc nhận đường dẫn file mô phỏng. Dùng `make -C applications clean` sau khi thử.
EOF
write_file 'applications/pi-health.c' <<'EOF'
#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <unistd.h>

static long number(const char *s)
{
    char *end;
    errno = 0;
    long n = strtol(s, &end, 10);
    if (errno || end == s || *end || n < 1 || n > 86400)
        return -1;
    return n;
}

static int sample(void)
{
    char line[256];
    unsigned long available;
    double uptime;
    FILE *fp = fopen("/proc/uptime", "r");
    if (!fp) {
        perror("/proc/uptime");
        return 1;
    }
    int valid = fscanf(fp, "%lf", &uptime);
    fclose(fp);
    if (valid != 1) {
        fputs("Invalid uptime\n", stderr);
        return 1;
    }
    fp = fopen("/proc/meminfo", "r");
    if (!fp) {
        perror("/proc/meminfo");
        return 1;
    }
    while (fgets(line, sizeof line, fp)) {
        if (sscanf(line, "MemAvailable: %lu", &available) == 1) {
            fclose(fp);
            if (printf("uptime_s=%.2f mem_available_kib=%lu\n", uptime, available) < 0 ||
                fflush(stdout) == EOF) {
                perror("stdout");
                return 1;
            }
            return 0;
        }
    }
    fclose(fp);
    fputs("Cannot read MemAvailable\n", stderr);
    return 1;
}

int main(int argc, char **argv)
{
    long interval = argc > 1 ? number(argv[1]) : 5;
    long count = argc > 2 ? number(argv[2]) : 0;
    if (argc > 3 || interval < 0 || count < 0) {
        fprintf(stderr, "Usage: %s [seconds [samples]] (1..86400)\n", argv[0]);
        return 2;
    }
    for (;;) {
        if (sample())
            return 1;
        if (count && --count == 0)
            return 0;
        sleep((unsigned int)interval);
    }
}
EOF
write_file 'applications/read-device.c' <<'EOF'
#include <stdio.h>

int main(int argc, char **argv)
{
    const char *path = argc > 1 ? argv[1] : "/dev/pi_lab";
    FILE *fp = fopen(path, "r");
    if (!fp) {
        perror(path);
        return 1;
    }
    char buf[128];
    while (fgets(buf, sizeof buf, fp)) {
        if (fputs(buf, stdout) == EOF) {
            fclose(fp);
            return 1;
        }
    }
    int failed = ferror(fp);
    fclose(fp);
    return failed || fflush(stdout) == EOF;
}
EOF
write_file 'benchmarks/README.md' <<'EOF'
# Kết quả thực nghiệm

[Roadmap](../roadmap/README.md) · [A/B](../09-ab-update/runbook.md)

Mỗi lượt ghi một dòng. Giữ nguyên nguồn, thẻ, kernel, workload. Dùng cùng hai mốc thời gian và ghi riêng thời gian chờ build. Tính median sau ít nhất ba lần cùng điều kiện.

| Mục | Mốc đầu → cuối | Đơn vị | SHA / boot ID | Kết quả | Log |
|---|---|---|---|---|---|
| Boot Linux | Kernel → mẫu đầu | s | | | |
| RAM | Sau 60 s, 5 mẫu | KiB | | | |
| Rollback | Lệnh trial → mẫu đầu A | s | | | |
| Data | Trước → sau rollback | SHA-256 | | | |

Không điền số giả định vào bảng. Nếu phép đo thất bại, giữ cả lần đó trong mẫu số khi báo cáo tỉ lệ thành công.
EOF
write_file 'cheatsheets/README.md' <<'EOF'
# Lệnh tra nhanh

- [bitbake](bitbake.md)
- [git](git.md)
- [systemd](systemd.md)
- [kernel-module](kernel-module.md)
- [dtc](dtc.md)
- [gdb](gdb.md)
EOF
write_file 'cheatsheets/bitbake.md' <<'EOF'
# bitbake

BB · terminal đã source build

```bash
bitbake-layers show-layers
bitbake-layers show-recipes pi-health
bitbake -c listtasks pi-health
bitbake -e pi-health | grep "^S="
bitbake pi-health
oe-pkgdata-util list-pkg-files pi-health
```

Tra đúng provider, biến S và package trước khi sửa recipe.
EOF
write_file 'cheatsheets/dtc.md' <<'EOF'
# dtc

PC · root repo

```bash
dtc -@ -I dts -O dtb -o /tmp/lab.dtbo device-tree-overlays/pi-lab.dts
dtc -I dtb -O dts /tmp/lab.dtbo
```

Kiểm tra target-path và compatible.
EOF
write_file 'cheatsheets/gdb.md' <<'EOF'
# gdb

PC · root repo

```bash
gcc -g -O0 applications/pi-health.c -o /tmp/pi-health-debug
gdb -q -batch -ex "break main" -ex run -ex bt --args /tmp/pi-health-debug 1 2
```

Dùng binary có symbol, xác nhận stack frame và tham số.
EOF
write_file 'cheatsheets/git.md' <<'EOF'
# git

PC · root repo

```bash
git status --short
git diff
git add PROGRESS.md README.md
git diff --cached
git log -5 --oneline
```

Sau khi xem diff, commit riêng từng ngày.
EOF
write_file 'cheatsheets/kernel-module.md' <<'EOF'
# kernel-module

Pi · driver image

```bash
uname -r
modinfo pi-hello
modprobe pi-hello
lsmod | grep pi_hello
rmmod pi_hello
dmesg | tail -15
```

So vermagic trước khi điều tra symbol.
EOF
write_file 'cheatsheets/systemd.md' <<'EOF'
# systemd

Pi · image có app

```bash
systemctl status pi-health --no-pager
systemctl cat pi-health
journalctl -b -u pi-health -n 20 --no-pager
systemctl --failed
```

Đối chiếu ExecStart, exit code và boot hiện tại.
EOF
write_file 'device-tree-overlays/Makefile' <<'EOF'
pi-lab.dtbo: pi-lab.dts
	dtc -@ -I dts -O dtb -o $@ $<
EOF
write_file 'device-tree-overlays/README.md' <<'EOF'
# Từ overlay đến /dev/pi_lab

Điều kiện: image bsp-driver-image đã boot được, dùng firmware Pi nạp Device Tree. Overlay chỉ tạo một node ảo ở root. Cấu hình phân vùng FAT phụ thuộc BSP, cần kiểm tra lại với phiên bản [Scarthgap].

**PC Ubuntu** từ root repo, sau khi tắt Pi và cắm thẻ vào PC. Dùng lsblk để tìm mountpoint phân vùng FAT chứa config.txt và overlays/. Nhập đúng đường dẫn đang mount. Đoạn lệnh tạo backup trước khi thêm cấu hình.

```bash
sudo apt install device-tree-compiler
make -C device-tree-overlays
lsblk -o PATH,FSTYPE,LABEL,SIZE,MOUNTPOINTS
read -rp 'Mountpoint FAT của thẻ Pi: ' boot
(
  set -eu
  mountpoint -q "$boot"
  test "$(findmnt -no FSTYPE -T "$boot")" = vfat
  test -d "$boot/overlays"
  test -f "$boot/config.txt"
  sudo cp -n "$boot/config.txt" "$boot/config.txt.before-lab"
  sudo install -m 0644 device-tree-overlays/pi-lab.dtbo "$boot/overlays/"
  if ! grep -qx 'dtoverlay=pi-lab' "$boot/config.txt"; then
    printf '\n[all]\ndtoverlay=pi-lab\n' | sudo tee -a "$boot/config.txt"
  fi
  sync
)
```

Tháo an toàn rồi boot lại. Trên **Pi**:

```sh
tr '\0' '\n' </proc/device-tree/pi-lab/compatible
modprobe pi-lab
ls -l /sys/bus/platform/drivers/pi-lab
read-device /dev/pi_lab
```

Mong đợi training,pi-lab, symlink device và pi-lab ready. Nếu thiếu node, kiểm tra vị trí FAT, overlay_prefix và file DTBO. Nếu node có mặt nhưng chưa bind, so compatible và xem dmesg. Để gỡ thử nghiệm, xóa dòng dtoverlay=pi-lab trên thẻ rồi reboot. Ghi image mới sẽ cần cài lại overlay thủ công. Bài mở rộng là đóng gói DTBO vào boot partition của Wic.

[Raspberry Pi](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [Kernel overlay notes](https://docs.kernel.org/devicetree/overlay-notes.html)
EOF
write_file 'device-tree-overlays/pi-lab.dts' <<'EOF'
/dts-v1/;
/plugin/;

/ {
    compatible = "brcm,bcm2712";
    fragment@0 {
        target-path = "/";
        __overlay__ {
            pi-lab {
                compatible = "training,pi-lab";
                status = "okay";
            };
        };
    };
};
EOF
write_file 'diagrams/README.md' <<'EOF'
# Sơ đồ

- [Build flow](build-flow.md)
- [Boot flow](boot-flow.md)
- [Driver architecture](driver-architecture.md)
- [A/B update flow](ab-update.md)
EOF
write_file 'diagrams/ab-update.md' <<'EOF'
# A/B update flow

```mermaid
flowchart TD
    A[Chạy A] --> B[Cài rootfs B]
    B --> C[Trial boot B]
    C --> D{Mẫu mới hợp lệ?}
    D -->|Có| E[Commit B nếu đã triển khai]
    D -->|Lỗi dịch vụ| F[Ghi log vào data]
    F --> G[Reboot thường]
    G --> H[Trở về A]
    H --> I[Kiểm tra hash]
```
EOF
write_file 'diagrams/boot-flow.md' <<'EOF'
# Boot flow

```mermaid
flowchart TD
    A[Boot ROM] --> B[EEPROM bootloader]
    B --> C[FAT và config.txt]
    C --> D[Kernel và DTB]
    C --> E[cmdline.txt]
    E --> F[Mount root]
    D --> F
    F --> G[systemd PID 1]
    G --> H[pi-health]
```
EOF
write_file 'diagrams/build-flow.md' <<'EOF'
# Build flow

```mermaid
flowchart TD
    A[Layers và local.conf] --> B[BitBake parse]
    B --> C{Có sstate phù hợp?}
    C -->|Có| D[Khôi phục task]
    C -->|Thiếu| E[Fetch và compile]
    E --> F[Install và package]
    D --> G[Root filesystem]
    F --> G
    G --> H[Wic image]
```
EOF
write_file 'diagrams/driver-architecture.md' <<'EOF'
# Driver architecture

```mermaid
flowchart TD
    A[Device Tree node] --> B[Platform device]
    C[Module pi-lab] --> D[Platform driver]
    B --> E{Match compatible}
    D --> E
    E -->|Có| F[probe]
    F --> G[miscdevice]
    G --> H["/dev/pi_lab"]
    I[read-device] --> H
    E -->|Chưa| J[Kiểm tra modalias]
```
EOF
write_file 'images/README.md' <<'EOF'
# Ảnh thực hành

Đặt tên `day-08-first-boot.png`. Cắt thông tin cá nhân, token và địa chỉ mạng trước khi push. Kèm mô tả ảnh, ngày, revision và lệnh đã chạy.
EOF
write_file 'kernel-modules/README.md' <<'EOF'
# Modules ngoài cây

pi-hello chỉ ghi log init/exit. pi-lab bind node thử nghiệm, dùng miscdevice đọc chuỗi cố định. Module chỉ hỗ trợ một thực thể của node. Đọc [bài overlay](../device-tree-overlays/README.md) trước khi nạp. Hai module dùng GPL-2.0-only. Dùng BitBake để lấy đúng KERNEL_SRC và flags cho target.
EOF
write_file 'kernel-modules/pi-hello/Makefile' <<'EOF'
obj-m := pi-hello.o
.PHONY: all modules_install
all:
	$(MAKE) -C $(KERNEL_SRC) M=$(CURDIR) modules
modules_install:
	$(MAKE) -C $(KERNEL_SRC) M=$(CURDIR) modules_install
EOF
write_file 'kernel-modules/pi-hello/pi-hello.c' <<'EOF'
// SPDX-License-Identifier: GPL-2.0-only
#include <linux/module.h>
static int __init hello_start(void)
{
    pr_info("pi-hello: loaded\n");
    return 0;
}
static void __exit hello_stop(void)
{
    pr_info("pi-hello: unloaded\n");
}
module_init(hello_start);
module_exit(hello_stop);
MODULE_LICENSE("GPL");
EOF
write_file 'kernel-modules/pi-lab/Makefile' <<'EOF'
obj-m := pi-lab.o
.PHONY: all modules_install
all:
	$(MAKE) -C $(KERNEL_SRC) M=$(CURDIR) modules
modules_install:
	$(MAKE) -C $(KERNEL_SRC) M=$(CURDIR) modules_install
EOF
write_file 'kernel-modules/pi-lab/pi-lab.c' <<'EOF'
// SPDX-License-Identifier: GPL-2.0-only
#include <linux/module.h>
#include <linux/platform_device.h>
#include <linux/of.h>
#include <linux/miscdevice.h>
#include <linux/fs.h>
#include <linux/slab.h>

static ssize_t lab_read(struct file *file, char __user *dest,
                        size_t length, loff_t *offset)
{
    static const char message[] = "pi-lab ready\n";
    return simple_read_from_buffer(dest, length, offset, message,
                                   sizeof(message) - 1);
}

static const struct file_operations lab_ops = {
    .owner = THIS_MODULE,
    .read = lab_read,
};

static void release_misc(void *data)
{
    misc_deregister(data);
}

static int lab_probe(struct platform_device *pdev)
{
    struct miscdevice *misc;
    int error;

    misc = devm_kzalloc(&pdev->dev, sizeof(*misc), GFP_KERNEL);
    if (!misc)
        return -ENOMEM;
    misc->minor = MISC_DYNAMIC_MINOR;
    misc->name = "pi_lab";
    misc->parent = &pdev->dev;
    misc->fops = &lab_ops;
    error = misc_register(misc);
    if (error)
        return error;
    error = devm_add_action_or_reset(&pdev->dev, release_misc, misc);
    if (!error)
        dev_info(&pdev->dev, "pi-lab: ready\n");
    return error;
}

static const struct of_device_id lab_matches[] = {
    { .compatible = "training,pi-lab" },
    { }
};
MODULE_DEVICE_TABLE(of, lab_matches);

static struct platform_driver lab_driver = {
    .driver = {
        .name = "pi-lab",
        .of_match_table = lab_matches,
    },
    .probe = lab_probe,
};
module_platform_driver(lab_driver);
MODULE_LICENSE("GPL");
EOF
write_file 'keywords/01-embedded-linux.md' <<'EOF'
# Embedded Linux · từ khóa nâng cao

Đánh dấu sau khi giải thích được và ghi một ví dụ.

- [ ] epoll, signalfd, eventfd
- [ ] mmap và page fault
- [ ] ELF relocation, dynamic loader

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html)
EOF
write_file 'keywords/02-yocto-fundamentals.md' <<'EOF'
# Yocto Fundamentals · từ khóa nâng cao

Đánh dấu sau khi giải thích được và ghi một ví dụ.

- [ ] task hash và setscene
- [ ] hash equivalence
- [ ] BBMASK, BBFILE_PATTERN

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/brief-yoctoprojectqs/) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/layers.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)
EOF
write_file 'keywords/03-advanced-yocto.md' <<'EOF'
# Advanced Yocto · từ khóa nâng cao

Đánh dấu sau khi giải thích được và ghi một ví dụ.

- [ ] multiconfig
- [ ] reproducible builds
- [ ] eSDK, externalsrc

[docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/dev-manual/wic.html)
EOF
write_file 'keywords/04-bootloader.md' <<'EOF'
# Bootloader · từ khóa nâng cao

Đánh dấu sau khi giải thích được và ghi một ví dụ.

- [ ] bootcount, altbootcmd
- [ ] FIT và verified boot
- [ ] initramfs switch_root

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [docs.u-boot.org](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html) · [github.com](https://github.com/agherzan/meta-raspberrypi/tree/scarthgap)
EOF
write_file 'keywords/05-linux-kernel.md' <<'EOF'
# Linux Kernel · từ khóa nâng cao

Đánh dấu sau khi giải thích được và ghi một ví dụ.

- [ ] RCU và memory barrier
- [ ] preemption, lockdep
- [ ] workqueue, DMA API

[docs.kernel.org](https://docs.kernel.org/kbuild/modules.html) · [docs.yoctoproject.org](https://docs.yoctoproject.org/scarthgap/ref-manual/variables.html)
EOF
write_file 'keywords/06-device-tree.md' <<'EOF'
# Device Tree · từ khóa nâng cao

Đánh dấu sau khi giải thích được và ghi một ví dụ.

- [ ] pinctrl và interrupt-parent
- [ ] dt-schema và YAML bindings
- [ ] overlay fixups

[docs.kernel.org](https://docs.kernel.org/devicetree/overlay-notes.html) · [www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html)
EOF
write_file 'keywords/07-device-drivers.md' <<'EOF'
# Device Drivers · từ khóa nâng cao

Đánh dấu sau khi giải thích được và ghi một ví dụ.

- [ ] deferred probe
- [ ] devres và lifetime
- [ ] runtime PM và threaded IRQ

[docs.kernel.org](https://docs.kernel.org/driver-api/driver-model/binding.html) · [docs.kernel.org](https://docs.kernel.org/kbuild/modules.html)
EOF
write_file 'keywords/08-debugging.md' <<'EOF'
# Debugging · từ khóa nâng cao

Đánh dấu sau khi giải thích được và ghi một ví dụ.

- [ ] tracepoints và ftrace
- [ ] perf và flame graph
- [ ] coredump và symbol server

[sourceware.org](https://sourceware.org/gdb/current/onlinedocs/gdb.html) · [man7.org](https://man7.org/linux/man-pages/)
EOF
write_file 'keywords/09-ab-update.md' <<'EOF'
# A/B Update · từ khóa nâng cao

Đánh dấu sau khi giải thích được và ghi một ví dụ.

- [ ] RAUC boot chooser
- [ ] watchdog và boot limit
- [ ] data migration và anti-rollback

[www.raspberrypi.com](https://www.raspberrypi.com/documentation/computers/config_txt.html) · [rauc.readthedocs.io](https://rauc.readthedocs.io/en/latest/integration.html)
EOF
write_file 'keywords/README.md' <<'EOF'
# Từ khóa nâng cao

- [Embedded Linux](01-embedded-linux.md)
- [Yocto Fundamentals](02-yocto-fundamentals.md)
- [Advanced Yocto](03-advanced-yocto.md)
- [Bootloader](04-bootloader.md)
- [Linux Kernel](05-linux-kernel.md)
- [Device Tree](06-device-tree.md)
- [Device Drivers](07-device-drivers.md)
- [Debugging](08-debugging.md)
- [A/B Update](09-ab-update.md)
EOF
write_file 'meta-custom/README.md' <<'EOF'
# meta-custom

Layer Scarthgap tham chiếu source ở hai thư mục applications và kernel-modules ngay cạnh layer. Thêm bằng bitbake-layers add-layer như [hướng dẫn](../roadmap/build.md). bsp-lab-image chứa app và unit, bsp-driver-image thêm hai modules. Giữ nguyên vị trí tương đối khi di chuyển repo.
EOF
write_file 'meta-custom/conf/layer.conf' <<'EOF'
BBPATH .= ":${LAYERDIR}"
BBFILES += "${LAYERDIR}/recipes-*/*/*.bb"
BBFILE_COLLECTIONS += "bsptraining"
BBFILE_PATTERN_bsptraining = "^${LAYERDIR}/"
BBFILE_PRIORITY_bsptraining = "6"
LAYERDEPENDS_bsptraining = "core"
LAYERSERIES_COMPAT_bsptraining = "scarthgap"
EOF
write_file 'meta-custom/recipes-apps/pi-health/files/pi-health.service' <<'EOF'
[Unit]
Description=Pi health sampler

[Service]
ExecStart=/usr/bin/pi-health 5
Restart=on-failure
RestartSec=3

[Install]
WantedBy=multi-user.target
EOF
write_file 'meta-custom/recipes-apps/pi-health/pi-health_1.0.bb' <<'EOF'
SUMMARY = "Pi health sampler and reader"
LICENSE = "CLOSED"
FILESEXTRAPATHS:prepend := "${THISDIR}/../../../applications:"
SRC_URI = "file://Makefile file://pi-health.c file://read-device.c file://pi-health.service"
S = "${WORKDIR}"
inherit systemd
SYSTEMD_SERVICE:${PN} = "pi-health.service"
do_compile() {
    oe_runmake CC="${CC}" CFLAGS="${CFLAGS}" LDFLAGS="${LDFLAGS}"
}
do_install() {
    install -d ${D}${bindir} ${D}${systemd_system_unitdir}
    install -m 0755 pi-health read-device ${D}${bindir}/
    install -m 0644 pi-health.service ${D}${systemd_system_unitdir}/
}
EOF
write_file 'meta-custom/recipes-core/images/bsp-driver-image.bb' <<'EOF'
require recipes-core/images/bsp-lab-image.bb
SUMMARY = "Training image with external kernel modules"
IMAGE_INSTALL:append = " kmod kernel-module-pi-hello kernel-module-pi-lab"
EOF
write_file 'meta-custom/recipes-core/images/bsp-lab-image.bb' <<'EOF'
require recipes-core/images/core-image-minimal.bb
SUMMARY = "Console image for BSP exercises"
IMAGE_INSTALL:append = " pi-health"
EOF
write_file 'meta-custom/recipes-kernel/pi-hello/pi-hello_1.0.bb' <<'EOF'
SUMMARY = "Training module pi-hello"
LICENSE = "GPL-2.0-only"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/GPL-2.0-only;md5=801f80980d171dd6425610833a22dbe6"
inherit module
FILESEXTRAPATHS:prepend := "${THISDIR}/../../../kernel-modules/pi-hello:"
SRC_URI = "file://Makefile file://pi-hello.c"
S = "${WORKDIR}"
EOF
write_file 'meta-custom/recipes-kernel/pi-lab/pi-lab_1.0.bb' <<'EOF'
SUMMARY = "Training module pi-lab"
LICENSE = "GPL-2.0-only"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/GPL-2.0-only;md5=801f80980d171dd6425610833a22dbe6"
inherit module
FILESEXTRAPATHS:prepend := "${THISDIR}/../../../kernel-modules/pi-lab:"
SRC_URI = "file://Makefile file://pi-lab.c"
S = "${WORKDIR}"
EOF
write_file 'roadmap/README.md' <<'EOF'
# Lộ trình 45 ngày

[Theo ngày](daily.md) · [Hướng dẫn build](build.md) · [Tiến độ](../PROGRESS.md)

| Giai đoạn | Ngày | Sản phẩm |
|---|---|---|
| [Embedded Linux](../01-embedded-linux/README.md) | 01–05 | Log có ba mẫu, một lần nhập sai và trạng thái transient unit. |
| [Yocto Fundamentals](../02-yocto-fundamentals/README.md) | 06–12 | Commit của hai upstream, manifest image, log aarch64 và file trong package. |
| [Advanced Yocto](../03-advanced-yocto/README.md) | 13–18 | Image có app, service và bản ghi cấu hình kèm sơ đồ phân vùng. |
| [Bootloader](../04-bootloader/README.md) | 19–23 | Một bảng nối từng bước boot với bằng chứng và nguồn log. |
| [Linux Kernel](../05-linux-kernel/README.md) | 24–29 | Kernel release, package module và hai dòng log nạp/gỡ. |
| [Device Tree](../06-device-tree/README.md) | 30–31 | Source overlay, bản decompile và thuộc tính thực tế từ board. |
| [Device Drivers](../07-device-drivers/README.md) | 32–36 | Bằng chứng probe, symlink driver và kết quả đọc /dev/pi_lab. |
| [Debugging](../08-debugging/README.md) | 37–40 | Một lỗi tái hiện được và bảng trước/sau có điều kiện đo. |
| [A/B Update](../09-ab-update/README.md) | 41–45 | Hai boot ID, log lỗi B, log A phục hồi, checksum và thời gian đo. |

Mỗi buổi dành 40 phút đọc, 100–140 phút làm bài, 25 phút debug và 15–35 phút ghi log, commit. Build lâu có thể chạy qua buổi sau. Nếu bị chặn, ghi bằng chứng và học phần đọc source độc lập.
EOF
write_file 'roadmap/build.md' <<'EOF'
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
EOF
write_file 'roadmap/daily.md' <<'EOF'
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
EOF
write_file 'roadmap/tree.md' <<'EOF'
# Cây thư mục đầy đủ

```text
yocto/
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug.md
│   │   ├── daily-log.md
│   │   └── question.md
│   ├── pull_request_template.md
│   └── workflows/
│       └── markdown-links.yml
├── .gitignore
├── 01-embedded-linux/
│   ├── README.md
│   ├── day-01/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-02/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-03/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-04/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   └── day-05/
│       ├── README.md
│       ├── logs/
│       │   └── .gitkeep
│       ├── notes.md
│       ├── practice.md
│       ├── source/
│       │   └── .gitkeep
│       ├── theory.md
│       └── troubleshooting.md
├── 02-yocto-fundamentals/
│   ├── README.md
│   ├── day-06/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-07/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-08/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-09/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-10/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-11/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   └── day-12/
│       ├── README.md
│       ├── logs/
│       │   └── .gitkeep
│       ├── notes.md
│       ├── practice.md
│       ├── source/
│       │   └── .gitkeep
│       ├── theory.md
│       └── troubleshooting.md
├── 03-advanced-yocto/
│   ├── README.md
│   ├── day-13/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-14/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-15/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-16/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-17/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   └── day-18/
│       ├── README.md
│       ├── logs/
│       │   └── .gitkeep
│       ├── notes.md
│       ├── practice.md
│       ├── source/
│       │   └── .gitkeep
│       ├── theory.md
│       └── troubleshooting.md
├── 04-bootloader/
│   ├── README.md
│   ├── day-19/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-20/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-21/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-22/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   └── day-23/
│       ├── README.md
│       ├── logs/
│       │   └── .gitkeep
│       ├── notes.md
│       ├── practice.md
│       ├── source/
│       │   └── .gitkeep
│       ├── theory.md
│       └── troubleshooting.md
├── 05-linux-kernel/
│   ├── README.md
│   ├── day-24/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-25/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-26/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-27/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-28/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   └── day-29/
│       ├── README.md
│       ├── logs/
│       │   └── .gitkeep
│       ├── notes.md
│       ├── practice.md
│       ├── source/
│       │   └── .gitkeep
│       ├── theory.md
│       └── troubleshooting.md
├── 06-device-tree/
│   ├── README.md
│   ├── day-30/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   └── day-31/
│       ├── README.md
│       ├── logs/
│       │   └── .gitkeep
│       ├── notes.md
│       ├── practice.md
│       ├── source/
│       │   └── .gitkeep
│       ├── theory.md
│       └── troubleshooting.md
├── 07-device-drivers/
│   ├── README.md
│   ├── day-32/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-33/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-34/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-35/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   └── day-36/
│       ├── README.md
│       ├── logs/
│       │   └── .gitkeep
│       ├── notes.md
│       ├── practice.md
│       ├── source/
│       │   └── .gitkeep
│       ├── theory.md
│       └── troubleshooting.md
├── 08-debugging/
│   ├── README.md
│   ├── day-37/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-38/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-39/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   └── day-40/
│       ├── README.md
│       ├── logs/
│       │   └── .gitkeep
│       ├── notes.md
│       ├── practice.md
│       ├── source/
│       │   └── .gitkeep
│       ├── theory.md
│       └── troubleshooting.md
├── 09-ab-update/
│   ├── README.md
│   ├── day-41/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-42/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-43/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-44/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   ├── day-45/
│   │   ├── README.md
│   │   ├── logs/
│   │   │   └── .gitkeep
│   │   ├── notes.md
│   │   ├── practice.md
│   │   ├── source/
│   │   │   └── .gitkeep
│   │   ├── theory.md
│   │   └── troubleshooting.md
│   └── runbook.md
├── PROGRESS.md
├── README.md
├── applications/
│   ├── Makefile
│   ├── README.md
│   ├── pi-health.c
│   └── read-device.c
├── benchmarks/
│   └── README.md
├── cheatsheets/
│   ├── README.md
│   ├── bitbake.md
│   ├── dtc.md
│   ├── gdb.md
│   ├── git.md
│   ├── kernel-module.md
│   └── systemd.md
├── device-tree-overlays/
│   ├── Makefile
│   ├── README.md
│   └── pi-lab.dts
├── diagrams/
│   ├── README.md
│   ├── ab-update.md
│   ├── boot-flow.md
│   ├── build-flow.md
│   └── driver-architecture.md
├── images/
│   └── README.md
├── kernel-modules/
│   ├── README.md
│   ├── pi-hello/
│   │   ├── Makefile
│   │   └── pi-hello.c
│   └── pi-lab/
│       ├── Makefile
│       └── pi-lab.c
├── keywords/
│   ├── 01-embedded-linux.md
│   ├── 02-yocto-fundamentals.md
│   ├── 03-advanced-yocto.md
│   ├── 04-bootloader.md
│   ├── 05-linux-kernel.md
│   ├── 06-device-tree.md
│   ├── 07-device-drivers.md
│   ├── 08-debugging.md
│   ├── 09-ab-update.md
│   └── README.md
├── meta-custom/
│   ├── README.md
│   ├── conf/
│   │   └── layer.conf
│   ├── recipes-apps/
│   │   └── pi-health/
│   │       ├── files/
│   │       │   └── pi-health.service
│   │       └── pi-health_1.0.bb
│   ├── recipes-core/
│   │   └── images/
│   │       ├── bsp-driver-image.bb
│   │       └── bsp-lab-image.bb
│   └── recipes-kernel/
│       ├── pi-hello/
│       │   └── pi-hello_1.0.bb
│       └── pi-lab/
│           └── pi-lab_1.0.bb
├── roadmap/
│   ├── README.md
│   ├── build.md
│   ├── daily.md
│   └── tree.md
├── scripts/
│   ├── README.md
│   ├── check-links.py
│   ├── create-yocto.sh
│   ├── simulate-ab.sh
│   └── update-progress.sh
├── templates/
│   └── day-XX/
│       ├── README.md
│       ├── logs/
│       │   └── .gitkeep
│       ├── notes.md
│       ├── practice.md
│       ├── source/
│       │   └── .gitkeep
│       ├── theory.md
│       └── troubleshooting.md
└── troubleshooting/
    └── README.md
```
EOF
write_file 'scripts/README.md' <<'EOF'
# Script

- `bash scripts/create-yocto.sh ~/yocto-new` tạo bản mẫu bằng Bash. File cũ giống hệt được bỏ qua. File khác nội dung được giữ lại và bản đề xuất nằm trong thư mục tạm in cuối lệnh. So sánh bằng diff trước khi merge.
- `bash scripts/update-progress.sh` tính lại badge từ PROGRESS.md. Với README tùy biến, giữ dòng badge từ bản mẫu.
- `python3 scripts/check-links.py` kiểm tra đường dẫn Markdown nội bộ dạng inline, bỏ qua block code, URL bên ngoài và anchor. CI chạy cùng script, cần Python 3.10+.
- `bash scripts/simulate-ab.sh fail` thử nhánh lỗi bằng file tạm.

Script khởi tạo là snapshot của bản mẫu, không tự thu thập log hay commit lên GitHub.
EOF
write_file 'scripts/check-links.py' <<'EOF'
"""Check relative inline links outside fenced code in repository Markdown."""
from pathlib import Path
import re
from urllib.parse import unquote, urlsplit

root = Path(__file__).resolve().parents[1]
errors = []
count = 0
for doc in root.rglob("*.md"):
    if set(doc.relative_to(root).parts) & {".git", "build", "downloads", "sstate-cache", "tmp"}:
        continue
    fence = None
    for number, line in enumerate(doc.read_text(encoding="utf-8").splitlines(), 1):
        start = re.match(r"^\s*(`{3,}|~{3,})", line)
        if start:
            mark = start.group(1)
            if fence is None:
                fence = mark
            elif mark.startswith(fence):
                fence = None
            continue
        if fence:
            continue
        for raw in re.findall(r"\]\(([^)]+)\)", line):
            link = urlsplit(raw.strip().strip("<>"))
            if link.scheme or link.netloc or not link.path:
                continue
            target = (doc.parent / unquote(link.path)).resolve()
            count += 1
            if not target.is_relative_to(root) or not target.exists():
                errors.append(f"{doc.relative_to(root)}:{number} -> {raw}")
print(f"{count} local paths checked")
if errors:
    raise SystemExit("\n".join(errors))
EOF
write_file 'scripts/simulate-ab.sh' <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
case ${1:-} in
    pass|fail) result=$1 ;;
    *) echo 'Usage: bash scripts/simulate-ab.sh pass|fail' >&2; exit 2 ;;
esac
lab=$(mktemp -d)
trap 'rm -rf "$lab"' EXIT
cd "$lab"
mkdir -p data
echo v1 > data/history
sha256sum data/history > history.sha256
echo A > default
echo B > trial
echo "simulation: default=$(cat default)"
slot=$(cat trial)
rm trial
echo "simulation: trial=$slot"
if [[ $result == pass ]]; then
    echo "$slot" > default
    echo "sample-ok: commit"
else
    echo "sample-missing: reboot"
fi
echo "next boot=$(cat default)"
sha256sum -c history.sha256
EOF
write_file 'scripts/update-progress.sh' <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
python3 - <<'PY'
from pathlib import Path
import re
rows = [line.split('|') for line in Path('PROGRESS.md').read_text().splitlines()
        if re.match(r'^\| \d\d \|',line)]
if [row[1].strip() for row in rows] != [f'{i:02}' for i in range(1,46)]:
    raise SystemExit("Cần đủ ngày 01–45 theo thứ tự.")
done = sum(r[3].strip() == 'Đã xong' for r in rows)
path = Path('README.md')
updated,n = re.subn(r'roadmap-\d+%2F45-blue',f'roadmap-{done}%2F45-blue',path.read_text())
if n != 1:
    raise SystemExit("README cần đúng một badge tiến độ.")
path.write_text(updated)
print(f'{done}/45')
PY
EOF
write_file 'templates/day-XX/README.md' <<'EOF'
# Ngày XX · [Tên bài]

[Giai đoạn](../../roadmap/README.md) · [Tiến độ](../../PROGRESS.md) · [Lý thuyết](theory.md) · [Thực hành](practice.md) · [Lỗi](troubleshooting.md) · [Nhật ký](notes.md)

## Mục tiêu

Sau buổi học, tôi có thể [thao tác] trên [host/board] và chứng minh bằng [log]. Ví dụ ngày 01: phân biệt kernel release, distro và kiến trúc.

## Kiến thức

Ghi cơ chế, đầu vào, đầu ra và giới hạn. Ví dụ: uname đọc thông tin kernel đang chạy, còn /etc/os-release mô tả user space.

## Checklist

- [ ] Dự đoán kết quả trước khi chạy.
- [ ] Lưu lệnh và phiên bản.
- [ ] Kiểm tra kết quả bằng một quan sát độc lập.
- [ ] Ghi kết luận, thời gian, commit và cập nhật PROGRESS.md.

## Lệnh thực hành mẫu

PC Ubuntu, tại thư mục ngày học:

~~~bash
uname -m
uname -r
cat /etc/os-release
~~~

## Kết quả mong đợi

PC x86_64 báo x86_64. Trên Pi 5 boot image 64-bit, mong đợi aarch64. Ghi output thật vào logs/result.txt.

## Tự kiểm tra

- Có thể kết luận điều gì từ kết quả?
- Nếu kết quả lệch dự đoán, thành phần nào cần kiểm tra đầu tiên?

## Tài liệu tham khảo

[Linux man-pages](https://man7.org/linux/man-pages/) · [Ví dụ ngày 01](../../01-embedded-linux/day-01/README.md)

## Thời gian thực tế và tự đánh giá

Ngày ___ · Học ___ phút · Chờ build ___ phút · Mức ___/5 (1 cần hướng dẫn, 3 tự làm lại, 5 tự giải thích và sửa lỗi).
EOF
write_file 'templates/day-XX/logs/.gitkeep' </dev/null
write_file 'templates/day-XX/notes.md' <<'EOF'
# Nhật ký ngày XX

- Ngày và thời lượng thực tế (phút) —
- Commit, host, image, kernel —
- Điều đã tự giải thích được —
- Vì sao hai máy chạy cùng distro có thể cần hai binary?
- Bằng chứng trong logs/ —
- Việc đầu tiên cho buổi sau —

[Ngày 01](README.md)
EOF
write_file 'templates/day-XX/practice.md' <<'EOF'
# Thực hành · Kiểm kê hệ thống

1. Ghi ngày, commit và môi trường trong [notes.md](notes.md). Kiểm tra điều kiện ở [tổng quan](../../01-embedded-linux/README.md).
2. Dự đoán output, rồi chạy từng bước. Dừng khi lệnh phụ thuộc thất bại.

**PC · Ubuntu, từ thư mục gốc repo**

Ghi lại CPU architecture, kernel và distro. Dự đoán kết quả trên Pi.

```bash
uname -m
uname -r
cat /etc/os-release
```

**Kết quả mong đợi**  
Lưu được ba thông tin và dự đoán aarch64 trên Pi.

3. Lưu output đã bỏ thông tin riêng tư vào `logs/result.txt`. Đặt thử nghiệm riêng trong `source/`. Nếu chạy trên Pi, chép phần log cần thiết về PC.
4. Thay một đầu vào, giữ nguyên các điều kiện còn lại và ghi khác biệt. Ghi lỗi theo [mẫu](troubleshooting.md).

| Phép thử | Mong đợi | Thực tế | Đạt? |
|---|---|---|---|
| Baseline | Lưu được ba thông tin và dự đoán aarch64 trên Pi. | | |
| Biến thể | | | |

[Quay lại ngày học](README.md)
EOF
write_file 'templates/day-XX/source/.gitkeep' </dev/null
write_file 'templates/day-XX/theory.md' <<'EOF'
# Kiểm kê hệ thống · Lý thuyết

uname cho biết kernel đang chạy, còn os-release mô tả user space.

## Từ cơ chế đến quan sát

Lưu được ba thông tin và dự đoán aarch64 trên Pi. Dựa trên đó, hãy chỉ ra dòng output nào chứng minh kết luận và dòng nào chỉ là thông tin bối cảnh.

| Điều cần giải thích | Ghi lại sau khi thử |
|---|---|
| Đầu vào hoặc thành phần tham gia | |
| Thao tác thay đổi trạng thái | |
| Dấu hiệu kiểm chứng | |
| Giả định phụ thuộc phiên bản | |

**Câu hỏi**  
Vì sao hai máy chạy cùng distro có thể cần hai binary?

[man7.org](https://man7.org/linux/man-pages/) · [www.freedesktop.org](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html) · [Thực hành](practice.md)
EOF
write_file 'templates/day-XX/troubleshooting.md' <<'EOF'
# Điều tra lỗi · Kiểm kê hệ thống

Tín hiệu cần kiểm tra trước tiên — Lưu được ba thông tin và dự đoán aarch64 trên Pi.

- [ ] Ghi chính xác lệnh, working directory, phiên bản và exit code.
- [ ] Lưu lỗi đầu tiên và các dòng ngay trước nó trong logs/.
- [ ] Đối chiếu [sổ lỗi theo tầng](../../troubleshooting/README.md).
- [ ] Thay một yếu tố và chạy lại đúng bài thử.

| Hiện tượng | Giả thuyết | Bằng chứng | Sửa đổi | Kết quả chạy lại |
|---|---|---|---|---|
| | | | | |

[Thực hành](practice.md)
EOF
write_file 'troubleshooting/README.md' <<'EOF'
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
EOF
write_file scripts/create-yocto.sh < "${BASH_SOURCE[0]}"
echo "Repo: $dest | Đã tạo: $added | Trùng nội dung: $kept"
if [[ -n "$conflicts" ]]; then
    echo "Bản đề xuất cần so sánh: $conflicts"
fi
