-- Trong SQL, toán tử logic có thứ tự ưu tiên khác nhau: AND luôn được ưu tiên thực hiện trước OR (tương tự như phép Nhân được thực hiện trước phép Cộng trong toán học).

-- Đoạn code của bạn Fresher:
-- WHERE district = 'Quận 1' OR district = 'Quận 3' AND rating > 4.0

-- Hệ thống sẽ hiểu và thực thi như sau:

-- Thực hiện cụm AND trước: Lấy các quán ở Quận 3 có rating > 4.0.

-- Sau đó mới thực hiện OR: Lấy tất cả các quán ở Quận 1 bất kể rating là bao nhiêu.
SELECT restaurant_name, address, rating
FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3') -- Sử dụng dấu ngoặc đơn
  AND rating > 4.0;
  