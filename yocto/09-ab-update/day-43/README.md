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
