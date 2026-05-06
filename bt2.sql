/*
========================================
1. PHÂN TÍCH LỖI (ONLY_FULL_GROUP_BY)
========================================

Query hiện tại:
SELECT hotel_id, room_name, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;

❌ Lỗi:
- room_name KHÔNG nằm trong GROUP BY
- room_name cũng KHÔNG phải hàm tổng hợp (MIN, MAX, SUM,...)

=> Vi phạm quy tắc:
👉 Mỗi cột trong SELECT phải:
   - hoặc nằm trong GROUP BY
   - hoặc là hàm tổng hợp

----------------------------------------
📌 Vì sao sai về mặt logic?

GROUP BY hotel_id nghĩa là:
- Mỗi hotel có nhiều phòng
- Nhưng chỉ lấy 1 dòng đại diện

👉 Vậy:
- MIN(price_per_night) thì OK (có ý nghĩa)
- room_name thì KHÔNG xác định:
   → phòng nào? (rẻ nhất hay random?)

=> MySQL Strict Mode chặn luôn (đúng chuẩn SQL)

========================================
2. CODE ĐÚNG (THEO YÊU CẦU ĐỀ)
========================================
*/

SELECT 
    hotel_id,
    MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;

/*
========================================
3. GIẢI THÍCH NGẮN GỌN
========================================

- GROUP BY hotel_id → gom theo khách sạn
- MIN(price_per_night) → lấy giá rẻ nhất

=> Kết quả:
hotel_id | min_price

=> Dùng để hiển thị:
"Giá chỉ từ: X VND"

========================================
4. (NÂNG CAO - NẾU MUỐN LẤY TÊN PHÒNG)
========================================

Nếu muốn lấy đúng room_name của phòng rẻ nhất:

Cách 1: Subquery
*/

SELECT r.hotel_id, r.room_name, r.price_per_night
FROM Rooms r
JOIN (
    SELECT hotel_id, MIN(price_per_night) AS min_price
    FROM Rooms
    GROUP BY hotel_id
) t 
ON r.hotel_id = t.hotel_id 
AND r.price_per_night = t.min_price;

/*
========================================
5. TÓM TẮT NHỚ NHANH
========================================

❌ Sai:
SELECT hotel_id, room_name, MIN(price)
GROUP BY hotel_id

✅ Đúng:
- Bỏ room_name
- Hoặc dùng subquery

========================================
*/