-- 1. Cấu trúc bảng đơn hàng hiện tại
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
    IsDeleted TINYINT(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Dữ liệu thực tế: Hỗn hợp đơn hàng thành công và đơn hàng bị hủy
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'),
('Trần Thị B', '2023-05-20', 300000, 'Canceled'),
('Lê Văn C', '2024-01-05', 850000, 'Completed');

-- giải pháp 1: ưu điểm là giải phóng dung lượng ổ cứng tốt, nhưng nhược điểm là không thể khôi phục lại dữ liệu khi đã xóa
-- giải pháp 2: ưu điểm là dữ liệu tuyệt đối an toàn, kế toán có thể truy xuất dữ liệu đầy đủ, nhược điểm là giải phóng bộ nhớ kém
-- => chốt lại là chọn phương án 2 vì: không gì quan trọng bằng dữ liệu của một doanh nghiệp hay một cơ sở, nên dữ liệu không thể nào được phép mất đi hay xóa đi một cách hoàn toàn như cách 1 được

-- Chuyển các đơn hàng Canceled sang trạng thái "Đã xóa logic"
UPDATE ORDERS 
SET IsDeleted = 1 
WHERE Status = 'Canceled';

-- 3. Vấn đề truy vấn chậm:
-- Mỗi khi tìm đơn hàng "sống", hệ thống vẫn phải quét qua dòng đơn "hủy"
-- vấn đề truy vấn chậm thì tôi đã sửa bằng câu lệnh bênh dưới, kẹp thêm điều kiện isdelêt để che đi các đơn hàng rác
SELECT * FROM ORDERS WHERE Status = 'Completed' AND IsDeleted = 0;