DECLARE
    v_num1    NUMBER;
    v_num2    NUMBER;
    v_result  NUMBER(10,2);
BEGIN
    -- Accept two numbers from the user
    v_num1 := &num1;
    v_num2 := &num2;

    DBMS_OUTPUT.PUT_LINE('Dividend : ' || v_num1);
    DBMS_OUTPUT.PUT_LINE('Divisor  : ' || v_num2);

    -- Raises ZERO_DIVIDE if v_num2 = 0
    v_result := v_num1 / v_num2;

    DBMS_OUTPUT.PUT_LINE('Result   : ' || v_result);

EXCEPTION
    WHEN ZERO_DIVIDE THEN
        DBMS_OUTPUT.PUT_LINE('Error: Division by zero is not allowed.');
        DBMS_OUTPUT.PUT_LINE('Please enter a non-zero divisor.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/