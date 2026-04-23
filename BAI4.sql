-- Đánh dấu các đơn hàng bị hủy là đã xóa (Soft Delete)
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';

-- Khi cần truy vấn đơn hàng "sống"
SELECT OrderID, CustomerName, OrderDate, TotalAmount
FROM ORDERS
WHERE Status = 'Completed'
  AND IsDeleted = 0;
-- Giải pháp 1: Hard Delete
-- Cách làm: Xóa hẳn các bản ghi có Status = 'Canceled' khỏi bảng bằng lệnh DELETE.
-- Giải phóng dung lượng ổ cứng ngay lập tức.
-- Tăng tốc độ truy vấn vì bảng nhỏ hơn.
-- Mất toàn bộ lịch sử đơn hàng hủy → không thể đối soát cho kế toán.
-- Không thể khôi phục nếu cần kiểm toán.