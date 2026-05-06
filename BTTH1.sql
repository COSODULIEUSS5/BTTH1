/* 
   BÀI TẬP: TRUY VẤN DỮ LIỆU CƠ BẢN VÀ ĐẶT TÊN ĐỊNH DANH (ALIAS)
   Công cụ: MySQL
*/

-- 0. Khởi tạo dữ liệu mẫu (để có thể chạy thực tế)
CREATE DATABASE IF NOT EXISTS CompanyDB;
USE CompanyDB;

CREATE TABLE IF NOT EXISTS Employees (
    ID INT,
    EmpName VARCHAR(100),
    Phone VARCHAR(15),
    Department VARCHAR(50)
);

INSERT INTO Employees (ID, EmpName, Phone, Department) VALUES
(101, 'Nguyen Van Anh', '0901234567', 'IT'),
(102, 'Tran Thi Bich', '0912345678', 'HR'),
(103, 'Le Van Chi', '0923456789', 'Marketing');


-- ==========================================================
-- BƯỚC 1: Lấy toàn bộ dữ liệu
-- Sử dụng ký tự * để chọn tất cả các cột từ bảng Employees.
-- ==========================================================
SELECT * FROM Employees;


-- ==========================================================
-- BƯỚC 2: Chọn cột cụ thể
-- Liệt kê các cột theo thứ tự yêu cầu: EmpName, Phone, ID, Department.
-- ==========================================================
SELECT EmpName, Phone, ID, Department 
FROM Employees;


-- ==========================================================
-- BƯỚC 3: Đặt tên định danh (Alias)
-- Sử dụng từ khóa AS để đổi tên cột sang tiếng Việt.
-- Lưu ý: Tên có khoảng trắng nên được đặt trong dấu nháy đơn '' hoặc nháy kép "".
-- ==========================================================
SELECT 
    ID AS 'Mã nhân viên', 
    EmpName AS 'Tên nhân viên', 
    Phone AS 'Số điện thoại', 
    Department AS 'Phòng ban'
FROM Employees;

/* 
   GIẢI THÍCH LÝ THUYẾT NHANH:
   1. SELECT: Dùng để chọn các trường dữ liệu bạn muốn hiển thị.
   2. FROM: Xác định nguồn dữ liệu (bảng nào).
   3. AS (Alias): Giúp đổi tên cột hiển thị ở kết quả cuối cùng mà không làm thay đổi cấu trúc bảng gốc. 
      Rất hữu ích khi muốn báo cáo thân thiện với người dùng.
*/