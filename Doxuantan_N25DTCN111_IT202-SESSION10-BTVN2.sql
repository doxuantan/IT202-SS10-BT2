-- =========================================
-- TẠO DATABASE
-- =========================================
CREATE DATABASE Hospital_Management;
USE Hospital_Management;

-- =========================================
-- TẠO BẢNG PATIENTS
-- =========================================
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================
-- PROCEDURE CHÈN 500.000 DỮ LIỆU GIẢ
-- =========================================
DELIMITER //

CREATE PROCEDURE InsertPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 500000 DO

        INSERT INTO Patients(full_name, phone, address)
        VALUES (
            CONCAT('Patient_', i),
            CONCAT(
                '09',
                FLOOR(10000000 + RAND() * 89999999)
            ),
            CONCAT('Address_', i)
        );

        SET i = i + 1;

    END WHILE;
END //

DELIMITER ;

-- =========================================
-- GỌI PROCEDURE
-- =========================================
CALL InsertPatients();

-- =========================================
-- KIỂM TRA SỐ LƯỢNG DỮ LIỆU
-- =========================================
SELECT COUNT(*) AS total_patients
FROM Patients;

-- =========================================
-- TRUY VẤN TRƯỚC KHI TẠO INDEX
-- =========================================
EXPLAIN
SELECT *
FROM Patients
WHERE phone = '0912345678';

-- Chạy thực tế để đo thời gian
SELECT *
FROM Patients
WHERE phone = '0912345678';

-- =========================================
-- TẠO INDEX CHO CỘT PHONE
-- =========================================
CREATE INDEX idx_phone
ON Patients(phone);

-- =========================================
-- TRUY VẤN SAU KHI TẠO INDEX
-- =========================================
EXPLAIN
SELECT *
FROM Patients
WHERE phone = '0912345678';

-- Chạy thực tế để đo thời gian
SELECT *
FROM Patients
WHERE phone = '0912345678';

-- =========================================
-- XÓA INDEX ĐỂ SO SÁNH
-- =========================================
DROP INDEX idx_phone
ON Patients;

-- =========================================
-- TEST INSERT 1000 DÒNG KHÔNG INDEX
-- =========================================
DELIMITER //

CREATE PROCEDURE Insert1000_NoIndex()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 1000 DO

        INSERT INTO Patients(full_name, phone, address)
        VALUES (
            CONCAT('NoIndex_', i),
            CONCAT(
                '09',
                FLOOR(10000000 + RAND() * 89999999)
            ),
            CONCAT('Address_', i)
        );

        SET i = i + 1;

    END WHILE;
END //

DELIMITER ;

CALL Insert1000_NoIndex();

-- =========================================
-- TẠO INDEX LẠI
-- =========================================
CREATE INDEX idx_phone
ON Patients(phone);

-- =========================================
-- TEST INSERT 1000 DÒNG CÓ INDEX
-- =========================================
DELIMITER //

CREATE PROCEDURE Insert1000_WithIndex()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 1000 DO

        INSERT INTO Patients(full_name, phone, address)
        VALUES (
            CONCAT('WithIndex_', i),
            CONCAT(
                '09',
                FLOOR(10000000 + RAND() * 89999999)
            ),
            CONCAT('Address_', i)
        );

        SET i = i + 1;

    END WHILE;
END //

DELIMITER ;

CALL Insert1000_WithIndex();