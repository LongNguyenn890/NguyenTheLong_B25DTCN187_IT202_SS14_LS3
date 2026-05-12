DELIMITER //
CREATE PROCEDURE dispense_medicine (
	IN p_patient_id INT,
    IN p_medicine_id INT,
    IN p_stock INT
)
BEGIN 
	DECLARE v_stock INT;
    DEcLARE v_price DECIMAL(18,2);
    DECLARE v_total DECIMAL(18,2);
	START TRANSACTION;
    
    IF p_stock < 0
    THEN 
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Loi: So luong phai lon hon 0';
	END IF;
    
	SELECT stock, price
    INTO v_stock, v_price
    FROM medicines
    WHERE medicine_id = p_medicine_id;
    
    IF v_stock < p_stock
    THEN 
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Loi: So luong ton kho khong du';
	END IF;
    
	UPDATE medicines
    SET stock = stock - p_stock
    WHERE medicine_id = p_medicine_id;

    SET v_total = v_price * p_stock;

    UPDATE patient_invoices
    SET total_due = total_due + v_total
    WHERE patient_id = p_patient_id;

    COMMIT;
END
// DELIMITER ;

CALL dispense_medicine(1, 1, 5);

CALL dispense_medicine(1, 1, 201);