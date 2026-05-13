-- Phần B: Sửa chữa mã nguồn
DROP PROCEDURE IF EXISTS AddInventory;
-- Phần A: Tái hiện lỗi
CALL AddInventory(10, -500);
DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    IF p_quantity IS NULL OR p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'So luong nhap kho phai lon hon 0';
    ELSE
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    END IF;
END //

DELIMITER ;