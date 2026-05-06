use RikkeiClinicDB;

DELIMITER //
CREATE PROCEDURE CalculateDischargeFee(
	IN p_totalCost DECIMAL(18,2),
	IN p_patientType VARCHAR(20),
    OUT p_finalAmount DECIMAL(18,2),
    OUT p_content VARCHAR(100)
)
BEGIN 
	IF p_totalCost < 0 THEN
		SET p_finalAmount = 0;
        SET p_content = 'Lỗi: Chi phí không hợp lệ';
	ELSE 
		IF  p_patientType = 'BHYT' THEN
			SET p_finalAmount = p_totalCost * 0.2;
		ELSEIF p_patientType = 'VIP' THEN
			SET p_finalAmount = p_totalCost * 0.9;
		ELSE 
			SET p_finalAmount = p_totalCost;
		END IF;       
        
        SET p_content = 'Đã tính toán xong';
	END IF;
END //
DELIMITER ;



-- Kiểm thử
-- chặn
CALL CalculateDischargeFee(-500000, 'VIP' , @final_amount, @content );
SELECT @final_amount, @content ;

-- BHYT
CALL CalculateDischargeFee(500000, 'BHYT' , @final_amount, @content );
SELECT @final_amount, @content ;

-- VIP
CALL CalculateDischargeFee(1000000, 'VIP' , @final_amount, @content );
SELECT @final_amount, @content ;

-- Thường
CALL CalculateDischargeFee(700000, 'THUONG' , @final_amount, @content );
SELECT @final_amount, @content ;