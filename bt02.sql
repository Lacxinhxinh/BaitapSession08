CREATE TABLE inventory (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    quantity INT
);

CREATE OR REPLACE PROCEDURE check_stock(
    IN p_id INT,
    IN p_qty INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    current_qty INT;
BEGIN
    -- Lấy số lượng tồn
    SELECT quantity
    INTO current_qty
    FROM inventory
    WHERE product_id = p_id;

 
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Sản phẩm % không tồn tại trong kho', p_id;
    END IF;

  
    IF current_qty < p_qty THEN
        RAISE EXCEPTION 'Không đủ hàng trong kho';
    END IF;

   
    RAISE NOTICE 'Đủ hàng: tồn %, yêu cầu %', current_qty, p_qty;
END;
$$;
--2
--Đủ
CALL check_stock(1, 3);
--Không đủ
CALL check_stock(1, 20);
