/*
========================================
1. PHÂN TÍCH LỖI
========================================

Query sai:
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;

❌ Lỗi:
- SUM(total_price) là hàm tổng hợp (aggregate function)
- WHERE chạy TRƯỚC GROUP BY nên chưa có SUM để dùng
=> Database không hiểu -> lỗi cú pháp

📌 Thứ tự thực thi:
1. FROM
2. WHERE
3. GROUP BY
4. HAVING
5. SELECT

=> Muốn lọc theo SUM phải dùng HAVING, không phải WHERE

========================================
2. CODE ĐÚNG
========================================
*/

SELECT 
    city, 
    SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'   -- lọc dữ liệu thô trước
GROUP BY city                -- gom nhóm theo thành phố
HAVING SUM(total_price) > 0; -- lọc sau khi đã tính tổng

/*
========================================
3. GIẢI THÍCH NGẮN GỌN
========================================

- WHERE: lọc từng dòng (row)
- GROUP BY: gom nhóm
- HAVING: lọc sau khi đã tính toán (SUM, COUNT,...)

=> Quy tắc nhớ nhanh:
❗ Dữ liệu thô → WHERE
❗ Dữ liệu đã tính toán → HAVING

========================================
4. KẾT QUẢ
========================================

city        | revenue
------------|---------
Da Nang     | 5000000000
Nha Trang   | 3000000000

=> Dùng cho biểu đồ tròn (Pie Chart)
========================================
*/