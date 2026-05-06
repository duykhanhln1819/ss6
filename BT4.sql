/*
========================================
1. BÀI TOÁN
========================================

Tìm hotel_id thỏa:

1. Có >= 50 đơn COMPLETED
2. AVG(total_price) > 3,000,000

========================================
2. CÁCH 1 (SAI TƯ DUY - BAD PRACTICE)
========================================

- Gom toàn bộ dữ liệu (kể cả CANCELLED)
- Sau đó mới lọc bằng HAVING

=> Tốn tài nguyên (CPU, RAM)

*/

SELECT 
    hotel_id
FROM Bookings
GROUP BY hotel_id
HAVING 
    SUM(CASE WHEN status = 'COMPLETED' THEN 1 ELSE 0 END) >= 50
    AND AVG(CASE 
                WHEN status = 'COMPLETED' THEN total_price 
                ELSE NULL 
            END) > 3000000;

/*
========================================
3. CÁCH 2 (ĐÚNG & TỐI ƯU - RECOMMENDED)
========================================

- Lọc sớm bằng WHERE
- Chỉ giữ lại dữ liệu cần thiết (COMPLETED)
- Sau đó mới GROUP BY

=> Nhanh hơn rất nhiều

*/

SELECT 
    hotel_id
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50
    AND AVG(total_price) > 3000000;

/*
========================================
4. SO SÁNH HIỆU NĂNG
========================================

Cách 1:
- Load toàn bộ dữ liệu (kể cả rác)
- GROUP BY xong mới lọc
=> Tốn RAM + CPU

Cách 2:
- WHERE lọc trước
- Giảm dữ liệu ngay từ đầu
=> GROUP BY nhẹ hơn

📌 Kết luận:
👉 WHERE càng sớm → càng tốt

========================================
5. TÓM TẮT NHỚ NHANH
========================================

❗ WHERE: lọc trước (dữ liệu thô)
❗ HAVING: lọc sau (dữ liệu đã tính toán)

👉 Rule:
- Lọc được bằng WHERE → dùng WHERE
- Chỉ dùng HAVING khi cần dùng SUM, COUNT, AVG...

========================================
6. OUTPUT
========================================

hotel_id

=> Danh sách khách sạn đạt chuẩn

========================================
*/