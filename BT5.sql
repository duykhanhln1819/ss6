/*
========================================
1. BÀI TOÁN
========================================

Tìm các phòng:
- Có trong bảng Rooms
- Nhưng KHÔNG xuất hiện trong Bookings

=> "Phòng chết" (chưa từng được đặt)

========================================
2. BẪY NGUY HIỂM (NOT IN + NULL)
========================================

Cách viết sai (rất nhiều người dùng):

SELECT room_id, room_name
FROM Rooms
WHERE room_id NOT IN (
    SELECT room_id FROM Bookings
);

❌ Vấn đề:
- Nếu trong Bookings có 1 dòng room_id = NULL
=> toàn bộ NOT IN sẽ trả về KHÔNG có kết quả

----------------------------------------
📌 Giải thích dễ hiểu:

NOT IN thực chất là:
room_id != 1 AND room_id != 2 AND room_id != NULL

Mà:
room_id != NULL → UNKNOWN (không đúng cũng không sai)

=> Cả biểu thức bị "UNKNOWN"
=> SQL không trả dòng nào

========================================
3. CÁCH GIẢI AN TOÀN (RECOMMENDED)
========================================

Cách 1: Dùng NOT EXISTS (tốt nhất)
*/

SELECT r.room_id, r.room_name
FROM Rooms r
WHERE NOT EXISTS (
    SELECT 1
    FROM Bookings b
    WHERE b.room_id = r.room_id
);

/*
----------------------------------------
Cách 2: LEFT JOIN + IS NULL
----------------------------------------
*/

SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;

/*
========================================
4. TẠI SAO 2 CÁCH NÀY AN TOÀN?
========================================

- NOT EXISTS: kiểm tra từng dòng → không bị NULL phá
- LEFT JOIN: nếu không match → b.room_id = NULL → lọc được

========================================
5. TÓM TẮT NHỚ NHANH
========================================

❌ Tránh:
NOT IN (subquery có thể chứa NULL)

✅ Dùng:
- NOT EXISTS  (chuẩn nhất)
- LEFT JOIN + IS NULL

========================================
6. OUTPUT
========================================

room_id | room_name

=> Danh sách phòng chưa từng được đặt

========================================
*/