CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    price NUMERIC,
    discount_percent INT
);

--1
CREATE OR REPLACE PROCEDURE calculate_discount(
    IN p_id INT,
    OUT p_final_price NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_price NUMERIC;
    v_discount INT;
BEGIN
    
    SELECT price, discount_percent
    INTO v_price, v_discount
    FROM products
    WHERE id = p_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Product % not found', p_id;
    END IF;

   
    IF v_discount > 50 THEN
        v_discount := 50;
    END IF;

    
    p_final_price := v_price - (v_price * v_discount / 100.0);

    
    UPDATE products
    SET price = p_final_price
    WHERE id = p_id;
END;
$$;

--2

CALL calculate_discount(2, NULL);