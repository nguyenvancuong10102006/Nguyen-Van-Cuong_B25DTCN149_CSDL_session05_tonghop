-- bẩy logic : toán tử AND có độ ưu tiên cao hơn OR nên nếu viết bình thường máy sẽ hiểu là + tất cả lại. Cho nên trong trường hợp này phải sử dụng () nhóm nó lại thnah fphaanf duy nhất điều này khiến máy sẽ kiễm tra giá và trạng thái trước rôuif mới kiểm tra cụm sau 

-- chống b ẩy đầu vào trong trường hợp này tra sử dụng truy vấm LIMIT và OFFSẺT sử dụng các công thucứ tínha toán vừa học để chống bẩy đầu vào. khi chặn bẫy backend ta phải sử lý nó trước khi tính toán mặc định page <= 0 hoặc rỗng 

CREATE DATABASE IF NOT EXISTS cuongca_db;
USE cuongca_db;
DROP TABLE IF EXISTS Orders;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    user_id INT,
    total_amount DECIMAL(15,2),
    status VARCHAR(20),
    note TEXT,
    order_date DATETIME
);

INSERT INTO Orders (customer_name, user_id, total_amount, status, note, order_date) VALUES 
('Nguyễn Văn A', 101, 4500000, 'DELIVERED', 'Giao gấp trong giờ hành chính', '2026-04-20 10:00:00'),
('Trần Thị B', NULL, 3000000, 'SHIPPING', 'Đơn hàng hệ thống tự tạo', '2026-04-20 10:15:00'),
('Lê Văn C', 102, 10000000, 'DELIVERED', 'Đơn hàng giá trị cao', '2026-04-20 10:30:00'),
('Phạm Minh D', 103, 2500000, 'CANCELLED', 'Giao gấp', '2026-04-20 11:00:00'),
('Hoàng Lan E', NULL, 2100000, 'PENDING', 'Kiểm tra kỹ hàng', '2026-04-20 11:30:00'),
('Đặng Văn F', 104, 4200000, 'SHIPPING', 'Cần gấp lắm', '2026-04-20 11:45:00');

SELECT 
    order_id,
    customer_name,
    total_amount,
    status,

    CASE 
	WHEN total_amount > 4000000 THEN 'nguy hiểm'
	ELSE 'bình thường'
    END AS Alert_Level,
    note
FROM 
    Orders
WHERE 
    (total_amount BETWEEN 2000000 AND 5000000) -- điều kiện này dùng để chặn khoảng gias an toàn 
    AND status != 'CANCELLED'  -- dung để loại bỏ đon hàng đã hũy
    AND (
        note LIKE '%gấp%' 
        OR user_id IS NULL
    ) -- điều kiện này dùng khóa bẩy toán tử dấu % giúp tìm kiêmas từ khóa ở bất kỳ vị trị nào 

ORDER BY 
    total_amount DESC
    
LIMIT 20 OFFSET 0;