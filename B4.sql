-- Tạo Procedure tra cứu công nợ linh hoạt

DROP PROCEDURE IF EXISTS GetPatientDebt;

DELIMITER //

CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(20),
    OUT p_total_debt DECIMAL(15,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    DECLARE v_debt DECIMAL(15,2);

    IF p_patient_id IS NULL AND p_phone IS NULL THEN
        SET p_total_debt = 0;
        SET p_message = 'Lỗi: Không nhập dữ liệu tra cứu';
    ELSE
        SELECT total_debt INTO v_debt
        FROM Patients
        WHERE (patient_id = p_patient_id OR phone = p_phone)
        LIMIT 1;

        IF v_debt IS NULL THEN
            SET p_total_debt = 0;
            SET p_message = 'Không tìm thấy bệnh nhân';
        ELSE
            SET p_total_debt = v_debt;
            SET p_message = 'Đã tra cứu thành công';
        END IF;
    END IF;
END //

DELIMITER ;

-- Kiểm thử

-- 1. Chỉ truyền ID
CALL GetPatientDebt(5, NULL, @debt, @msg);
SELECT @debt AS TongNo, @msg AS ThongBao;

-- 2. Chỉ truyền Phone
CALL GetPatientDebt(NULL, '0909123456', @debt, @msg);
SELECT @debt AS TongNo, @msg AS ThongBao;

-- 3. Truyền NULL cả 2
CALL GetPatientDebt(NULL, NULL, @debt, @msg);
SELECT @debt AS TongNo, @msg AS ThongBao;

-- 4. Truyền dữ liệu không tồn tại
CALL GetPatientDebt(9999, NULL, @debt, @msg);
SELECT @debt AS TongNo, @msg AS ThongBao;
