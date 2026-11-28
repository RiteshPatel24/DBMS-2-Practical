CREATE OR REPLACE PROCEDURE raise_basic_pay (
    p_dno     IN STAFF.Dno%TYPE,
    p_percent IN NUMBER
)
IS
    v_rows NUMBER;
BEGIN
    -- Validate the percentage
    IF p_percent <= 0 THEN
        DBMS_OUTPUT.PUT_LINE('Error: Percentage must be greater than zero.');
        RETURN;
    END IF;

    UPDATE STAFF
    SET    BasicPay = BasicPay + (BasicPay * p_percent / 100)
    WHERE  Dno = p_dno;

    v_rows := SQL%ROWCOUNT;

    IF v_rows > 0 THEN
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Basic pay increased by ' || p_percent ||
                             '% for department ' || p_dno);
        DBMS_OUTPUT.PUT_LINE('Number of staff members updated: ' || v_rows);
    ELSE
        DBMS_OUTPUT.PUT_LINE('No staff members found in department ' || p_dno);
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END raise_basic_pay;
/





