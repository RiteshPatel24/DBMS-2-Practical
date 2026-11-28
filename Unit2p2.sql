DECLARE
    v_rank NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Top 3 Highest-Paid Staff Members');
    DBMS_OUTPUT.PUT_LINE('--------------------------------');
    DBMS_OUTPUT.PUT_LINE(RPAD('Rank', 6) || RPAD('Name', 15) || 'Basic Pay');
    DBMS_OUTPUT.PUT_LINE('--------------------------------');

    -- Cursor FOR loop: opens, fetches, and closes the cursor automatically
    FOR rec IN (SELECT SName, BasicPay
                FROM  (SELECT SName, BasicPay
                       FROM   STAFF
                       ORDER BY BasicPay DESC)
                WHERE ROWNUM <= 3)
    LOOP
        v_rank := v_rank + 1;
        DBMS_OUTPUT.PUT_LINE(RPAD(v_rank, 6) || RPAD(rec.SName, 15) || 'Rs. ' || rec.BasicPay);
    END LOOP;

    IF v_rank = 0 THEN
        DBMS_OUTPUT.PUT_LINE('No records found in the STAFF table.');
    END IF;

    DBMS_OUTPUT.PUT_LINE('--------------------------------');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
