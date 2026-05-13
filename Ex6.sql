CREATE DATABASE RikkeiClinicDB;
USE RikkeiClinicDB;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    date_of_birth DATE
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(18,2) NOT NULL
);

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

CREATE TABLE Beds (
    bed_id INT PRIMARY KEY,
    dept_id INT NOT NULL,
    patient_id INT DEFAULT NULL,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Employees(employee_id)
);

CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);

CREATE TABLE Medicines (
    medicine_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

CREATE TABLE Patient_Invoices (
    patient_id INT PRIMARY KEY,
    total_due DECIMAL(18,2) NOT NULL DEFAULT 0,
    last_updated DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

CREATE TABLE Services (
    service_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL
);

CREATE TABLE Wallets (
    patient_id INT PRIMARY KEY,
    balance DECIMAL(18,2) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'Active',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

CREATE TABLE Service_Usages (
    usage_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    service_id INT NOT NULL,
    actual_price DECIMAL(18,2) DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);

INSERT INTO Patients (patient_id, full_name, phone, date_of_birth) VALUES
(1, 'Nguyen Van An', '0901111222', '1990-05-15'),
(2, 'Tran Thi Binh', '0912222333', '1985-08-20'),
(3, 'Le Hoang Cuong', '0923333444', '2000-12-01');

INSERT INTO Employees (employee_id, full_name, position, salary) VALUES
(101, 'Dr. Hoang Minh', 'Doctor', 20000.00),
(102, 'Dr. Lan Anh', 'Doctor', 25000.00),
(103, 'Nurse Thu Ha', 'Nurse', 12000.00);

INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Khoa Ngoai'),
(2, 'Khoa Noi'),
(3, 'Khoa ICU');

INSERT INTO Beds (bed_id, dept_id, patient_id) VALUES
(101, 1, 1),
(201, 2, NULL),
(301, 3, 2);

INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(104, 1, 101, '2026-06-10 08:30:00', 'Pending'),
(105, 2, 102, '2026-05-01 09:00:00', 'Completed'),
(106, 3, 101, '2026-05-02 10:00:00', 'Cancelled');

INSERT INTO Inventory (item_id, item_name, stock_quantity) VALUES
(10, 'Khau trang y te N95', 1000),
(11, 'Gang tay vo trung', 500),
(12, 'Dung dich sat khuan', 200);

INSERT INTO Medicines (medicine_id, name, price, stock) VALUES
(1, 'Amoxicillin 500mg', 15000, 100),
(2, 'Panadol Extra', 5000, 5);

INSERT INTO Patient_Invoices (patient_id, total_due) VALUES
(1, 1500000.00),
(2, 0),
(3, 0);

INSERT INTO Products (name, price, stock) VALUES
('May do huyet ap Omron', 850000.00, 20),
('May do duong huyet', 450000.00, 15);

INSERT INTO Services (service_id, name, price) VALUES
(1, 'Sieu am o bung', 200000.00),
(2, 'Xet nghiem mau', 150000.00),
(3, 'Chup X-Quang', 250000.00);

INSERT INTO Wallets (patient_id, balance, status) VALUES
(1, 500000.00, 'Active'),
(2, 50000.00, 'Active'),
(3, 1000000.00, 'Inactive');

-- =====================================================
-- PHẦN A: PHÂN TÍCH & THIẾT KẾ
-- =====================================================

-- INPUT:
-- p_patient_id:
-- Mã bệnh nhân

-- p_medicine_id:
-- Mã thuốc

-- p_quantity:
-- Số lượng thuốc kê

-- p_discount_code:
-- Mã giảm giá

-- OUTPUT:
-- p_message:
-- Thông báo trạng thái xử lý

-- Sử dụng OUT cho p_message
-- vì Procedure cần trả kết quả xử lý
-- ra ngoài cho Backend hiển thị

-- =====================================================
-- THIẾT KẾ LUỒNG XỬ LÝ
-- =====================================================

-- Bước 1:
-- Nhận dữ liệu đầu vào

-- Bước 2:
-- Lấy giá thuốc và tồn kho hiện tại

-- Bước 3:
-- Kiểm tra tồn kho có đủ không

-- Bước 4:
-- Nếu không đủ thuốc:
-- Hủy xử lý và trả thông báo lỗi

-- Bước 5:
-- Nếu đủ thuốc:
-- Trừ số lượng trong kho

-- Bước 6:
-- Tính tổng tiền:
-- quantity * price

-- Bước 7:
-- Kiểm tra mã giảm giá

-- Bước 8:
-- Nếu mã là NV-RIKKEI:
-- Giảm 50%

-- Bước 9:
-- Nếu mã sai hoặc NULL:
-- Tính theo giá gốc

-- Bước 10:
-- Cộng tiền vào total_due

-- Bước 11:
-- Trả thông báo thành công

-- =====================================================
-- LOCAL VARIABLES
-- =====================================================

-- v_price:
-- Lưu đơn giá thuốc

-- v_stock:
-- Lưu tồn kho hiện tại

-- v_total_amount:
-- Lưu tổng tiền trước giảm giá

-- v_final_amount:
-- Lưu số tiền cuối cùng sau giảm giá

DELIMITER //

CREATE PROCEDURE ProcessPrescription(
    IN p_patient_id INT,
    IN p_medicine_id INT,
    IN p_quantity INT,
    IN p_discount_code VARCHAR(50),
    OUT p_message VARCHAR(200)
)
BEGIN

    DECLARE v_price DECIMAL(18,2);
    DECLARE v_stock INT;
    DECLARE v_total_amount DECIMAL(18,2);
    DECLARE v_final_amount DECIMAL(18,2);

    SELECT price, stock
    INTO v_price, v_stock
    FROM Medicines
    WHERE medicine_id = p_medicine_id;

    IF p_quantity > v_stock THEN

        SET p_message = 'Thất bại: Kho không đủ thuốc';

    ELSE

        UPDATE Medicines
        SET stock = stock - p_quantity
        WHERE medicine_id = p_medicine_id;

        SET v_total_amount = p_quantity * v_price;

        IF p_discount_code = 'NV-RIKKEI' THEN

            SET v_final_amount = v_total_amount * 0.5;

        ELSE

            SET v_final_amount = v_total_amount;

        END IF;

        UPDATE Patient_Invoices
        SET total_due = total_due + v_final_amount
        WHERE patient_id = p_patient_id;

        SET p_message = 'Thành công: Đã xử lý đơn thuốc';

    END IF;

END //

DELIMITER ;

-- =====================================================
-- KIỂM THỬ 1:
-- KÊ ĐƠN BÌNH THƯỜNG KHÔNG CÓ MÃ GIẢM GIÁ
-- =====================================================

CALL ProcessPrescription(
    1,
    1,
    2,
    NULL,
    @message
);

SELECT @message;

SELECT * FROM Medicines;
SELECT * FROM Patient_Invoices;

-- =====================================================
-- KIỂM THỬ 2:
-- KÊ ĐƠN CÓ MÃ NV-RIKKEI
-- =====================================================

CALL ProcessPrescription(
    2,
    1,
    4,
    'NV-RIKKEI',
    @message
);

SELECT @message;

SELECT * FROM Medicines;
SELECT * FROM Patient_Invoices;

-- =====================================================
-- KIỂM THỬ 3:
-- KÊ ĐƠN VƯỢT QUÁ TỒN KHO
-- =====================================================

CALL ProcessPrescription(
    3,
    2,
    10,
    NULL,
    @message
);

SELECT @message;

SELECT * FROM Medicines;
SELECT * FROM Patient_Invoices;