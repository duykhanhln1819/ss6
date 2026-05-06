/*
========================================
1. PHÂN TÍCH BÀI TOÁN
========================================

Yêu cầu tìm user_id thỏa đồng thời:

1. Tổng số đơn >= 10
2. Số đơn bị hủy (status = 'CANCELLED') > 5

👉 Vấn đề:
- COUNT(*) đếm tổng đơn thì dễ
- Nhưng đếm riêng đơn CANCELLED trong cùng query phải dùng CASE

========================================
2. Ý TƯỞNG GIẢI
========================================

- GROUP BY user_id → gom theo từng người
- COUNT(*) → tổng số đơn
- SUM(CASE WHEN ...) → đếm có điều kiện

========================================
3. CODE CHUẨN
========================================
*/

SELECT 
    user_id,
    COUNT(*) AS total_orders,
    SUM(CASE 
            WHEN status = 'CANCELLED' THEN 1 
            ELSE 0 
        END) AS cancelled_orders
FROM Bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(CASE 
                WHEN status = 'CANCELLED' THEN 1 
                ELSE 0 
            END) > 5;

/*
========================================
4. GIẢI THÍCH NGẮN GỌN
========================================

- COUNT(*) >= 10 → đủ nhiều đơn
- SUM(CASE...) > 5 → hủy nhiều → nghi spam

📌 CASE hoạt động:
- Nếu status = 'CANCELLED' → +1
- Ngược lại → +0
=> SUM lại = số đơn bị hủy

========================================
5. KẾT QUẢ
========================================

user_id | total_orders | cancelled_orders

=> Danh sách tài khoản nghi vấn (fraud)

========================================
6. TÓM TẮT NHỚ NHANH
========================================

❗ Đếm tổng → COUNT(*)
❗ Đếm có điều kiện → SUM(CASE WHEN ...)

========================================
*/