DELIMITER $$

CREATE PROCEDURE UpdateCart(
    IN p_UserID INT,
    IN p_ProductID INT,
    IN p_Quantity INT
)
BEGIN
IF p_Quantity <= 0 THEN
	DELETE FROM CART_ITEMS
	WHERE UserID = p_UserID 
	AND ProductID = p_ProductID;
ELSE
	UPDATE CART_ITEMS
	SET Quantity = p_Quantity
	WHERE UserID = p_UserID 
	AND ProductID = p_ProductID;
    END IF;
END $$

DELIMITER ;