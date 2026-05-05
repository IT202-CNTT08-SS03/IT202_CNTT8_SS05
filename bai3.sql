SELECT driver_id, driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE' 
  AND trust_score >= 80 -- Hoặc dùng tham số :min_trust_score đã qua xử lý
ORDER BY 
    distance_km ASC,    -- Ưu tiên 1: Khoảng cách gần nhất (nhỏ nhất)
    trust_score DESC;   -- Ưu tiên 2: Nếu khoảng cách bằng nhau, ai điểm cao hơn đứng trước