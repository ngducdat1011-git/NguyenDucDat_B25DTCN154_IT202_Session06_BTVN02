-- việc cố tình nhét cột room_name vào câu lệnh SELECT trên lại vi phạm quy tắc toán học của phép gom nhóm (GROUP BY)vì room_name không 
-- nằm trong Group by và cũng không là kết quả của một hàm gom nhóm
-- Code ban đầu: 
SELECT hotel_id, room_name, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;

-- Code sửa lại
SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;