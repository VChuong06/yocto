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
