/*
nếu select * sẽ gây tốn và làm chậm hệ thống chỉ cần lọc ra những dữ liệu cần thiết như tên và email
 -city sẽ là hà nội
 - hàng không được mua lớn hơn 6 tháng vì vậy sẽ phải tính từ hôm này lùi về 6 tháng trước thì sẽ phải 
 là < ngày 01/10/2025
 
 - email thì ko được null
 - where lọc ra những tài khoản status bị khóa


*/

create database bai3;
use bai3;

-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY  auto_increment ,-- IDENTITY(1,1),
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
    Status VARCHAR(20), -- Trạng thái tài khoản (Active, Locked...)
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

-- 2. Dữ liệu mẫu với các "Bẫy dữ liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), 
-- Khách tiềm năng (hơn 6 tháng)
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'), 
-- Mới mua (loại)
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'), 
-- Lỗi: Không có Email
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'), 
-- Lỗi: Tài khoản bị khóa
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active') ;
-- Lỗi: Sai thành phố

select FUllName , Email from CUSTOMERS where City = 'Hà Nội'
									   and LastPurchaseDate < '2025-10-01'
									   and Email is not null
									   and Status = 'Active';
                                   
drop database bai3;