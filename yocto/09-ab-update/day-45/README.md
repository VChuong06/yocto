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
