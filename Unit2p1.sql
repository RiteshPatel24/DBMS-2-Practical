DECLARE
    v_rows NUMBER;
BEGIN
    -- Implicit cursor: UPDATE raises basic pay by 10% for Dno = 10
    UPDATE STAFF
    SET    BasicPay = BasicPay + (0.10 * BasicPay)
    WHERE  Dno = 10;

    -- Save the count immediately, before any other SQL statement runs
    v_rows := SQL%ROWCOUNT;

    IF v_rows > 0 THEN
        DBMS_OUTPUT.PUT_LINE('Basic pay increased by 10% for department 10.');
        DBMS_OUTPUT.PUT_LINE('Number of staff members updated: ' || v_rows);
    ELSE
        DBMS_OUTPUT.PUT_LINE('No staff members found in department number 10.');
    END IF;

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/