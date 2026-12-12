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
