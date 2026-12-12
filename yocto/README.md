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
