-- 1. Nguyên nhân lỗi:
-- Khi gom nhóm (`GROUP BY hotel_id`), một khách sạn có nhiều `room_name` khác nhau. 
-- Hệ quản trị CSDL tính ra được 1 giá `MIN` duy nhất, nhưng không biết phải chọn ngẫu nhiên `room_name` nào để hiển thị cùng dòng đó, gây ra sự mơ hồ. 

-- 2. Câu truy vấn đúng:
SELECT hotel_id, MIN(price_per_night) min_price
FROM Rooms
GROUP BY hotel_id;
