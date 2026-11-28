DECLARE
    v_code   NUMBER;
    v_msg    VARCHAR2(200);
    v_name   STAFF.SName%TYPE;
    v_result NUMBER;
    my_error EXCEPTION;            -- user-defined exception
BEGIN
    DBMS_OUTPUT.PUT_LINE('Demonstration of SQLCODE and SQLERRM');
    DBMS_OUTPUT.PUT_LINE('=====================================');

    -- 1. ZERO_DIVIDE
    BEGIN
        v_result := 100 / 0;
    EXCEPTION
        WHEN OTHERS THEN
            v_code := SQLCODE;
            v_msg  := SQLERRM;
            DBMS_OUTPUT.PUT_LINE('1. Division by zero');
            DBMS_OUTPUT.PUT_LINE('   SQLCODE : ' || v_code);
            DBMS_OUTPUT.PUT_LINE('   SQLERRM : ' || v_msg);
    END;

    -- 2. NO_DATA_FOUND
    BEGIN
        SELECT SName INTO v_name FROM STAFF WHERE SID = 999;
    EXCEPTION
        WHEN OTHERS THEN
            v_code := SQLCODE;
            v_msg  := SQLERRM;
            DBMS_OUTPUT.PUT_LINE('2. SELECT returns no row');
            DBMS_OUTPUT.PUT_LINE('   SQLCODE : ' || v_code);
            DBMS_OUTPUT.PUT_LINE('   SQLERRM : ' || v_msg);
    END;

    -- 3. TOO_MANY_ROWS
    BEGIN
        SELECT SName INTO v_name FROM STAFF WHERE Dno = 10;
    EXCEPTION
        WHEN OTHERS THEN
            v_code := SQLCODE;
            v_msg  := SQLERRM;
            DBMS_OUTPUT.PUT_LINE('3. SELECT returns many rows');
            DBMS_OUTPUT.PUT_LINE('   SQLCODE : ' || v_code);
            DBMS_OUTPUT.PUT_LINE('   SQLERRM : ' || v_msg);
    END;

    -- 4. DUP_VAL_ON_INDEX (SID is the primary key)
    BEGIN
        INSERT INTO STAFF VALUES (101, 'Test', 10, 'Sales', 'M', 25, 5000);
    EXCEPTION
        WHEN OTHERS THEN
            v_code := SQLCODE;
            v_msg  := SQLERRM;
            DBMS_OUTPUT.PUT_LINE('4. Duplicate primary key');
            DBMS_OUTPUT.PUT_LINE('   SQLCODE : ' || v_code);
            DBMS_OUTPUT.PUT_LINE('   SQLERRM : ' || v_msg);
    END;

    -- 5. User-defined exception (no error number attached)
    BEGIN
        RAISE my_error;
    EXCEPTION
        WHEN OTHERS THEN
            v_code := SQLCODE;
            v_msg  := SQLERRM;
            DBMS_OUTPUT.PUT_LINE('5. User-defined exception');
            DBMS_OUTPUT.PUT_LINE('   SQLCODE : ' || v_code);
            DBMS_OUTPUT.PUT_LINE('   SQLERRM : ' || v_msg);
    END;

    -- 6. RAISE_APPLICATION_ERROR with a custom number and message
    BEGIN
        RAISE_APPLICATION_ERROR(-20001, 'Basic pay cannot be negative');
    EXCEPTION
        WHEN OTHERS THEN
            v_code := SQLCODE;
            v_msg  := SQLERRM;
            DBMS_OUTPUT.PUT_LINE('6. RAISE_APPLICATION_ERROR');
            DBMS_OUTPUT.PUT_LINE('   SQLCODE : ' || v_code);
            DBMS_OUTPUT.PUT_LINE('   SQLERRM : ' || v_msg);
    END;

    -- 7. SQLERRM with an error number as argument (no error needs to occur)
    DBMS_OUTPUT.PUT_LINE('7. SQLERRM(-1476) : ' || SQLERRM(-1476));

    DBMS_OUTPUT.PUT_LINE('=====================================');
END;
/