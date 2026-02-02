CREATE SCHEMA session9_2;
USE session9_2;
CREATE TABLE customers (
customer_id INT AUTO_INCREMENT PRIMARY KEY,
customer_name VARCHAR (50) NOT NULL,
email VARCHAR (100) NOT NULL,
phone VARCHAR (15) NOT NULL,
address VARCHAR (255) NOT NULL
);
-- Bộ phận Marketing cần danh sách khách hàng để gửi email khuyến mãi.
-- Tuy nhiên, họ không cần (và không được phép thấy) thông tin chi tiết như địa chỉ nhà cụ thể hay lịch sử giao dịch.
-- Hãy tạo một View có tên view_customer_contact chỉ chứa các thông tin: 
-- customer_id, customer_name, email, và phone.
CREATE VIEW view_customer_contact 
AS 
SELECT  customer_id, customer_name, email, phone
FROM customers ;
SELECT * FROM view_customer_contact;