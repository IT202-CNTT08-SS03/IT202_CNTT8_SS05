-- Nguyên nhân: sử dụng LIMIT 5 mà không có ORDER BY. Trong cơ sở dữ liệu, bản ghi không có thứ tự tự nhiên; hệ thống sẽ bốc 5 dòng bất kỳ mà nó thấy trước. Do đó, danh sách không phải là quán mới nhất và bị thay đổi ngẫu nhiên mỗi khi tải lại trang.
SELECT restaurant_name, created_at
FROM Restaurants
ORDER BY created_at DESC
LIMIT 5;