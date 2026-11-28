DECLARE
    v_sid       STAFF.SID%TYPE;
    v_sname     STAFF.SName%TYPE;
    v_basic     STAFF.BasicPay%TYPE;
    v_da        NUMBER(10,2);
    v_hra       NUMBER(10,2);
    v_medical   CONSTANT NUMBER(10,2) := 500;
    v_pf        NUMBER(10,2);
    v_gross     NUMBER(10,2);
BEGIN
    -- Accept SID from the user
    v_sid := &sid;

    -- Fetch staff details
    SELECT SName, BasicPay
    INTO   v_sname, v_basic
    FROM   STAFF
    WHERE  SID = v_sid;

    -- Calculations
    v_da  := 0.50 * v_basic;
    v_hra := 0.15 * v_basic;
    v_pf  := 0.10 * v_basic;

    v_gross := v_basic + (v_da + v_hra + v_medical) - v_pf;

    -- Display output
    DBMS_OUTPUT.PUT_LINE('--------------------------------');
    DBMS_OUTPUT.PUT_LINE('Staff ID     : ' || v_sid);
    DBMS_OUTPUT.PUT_LINE('Staff Name   : ' || v_sname);
    DBMS_OUTPUT.PUT_LINE('Basic Pay    : Rs. ' || v_basic);
    DBMS_OUTPUT.PUT_LINE('DA (50%)     : Rs. ' || v_da);
    DBMS_OUTPUT.PUT_LINE('HRA (15%)    : Rs. ' || v_hra);
    DBMS_OUTPUT.PUT_LINE('Medical      : Rs. ' || v_medical);
    DBMS_OUTPUT.PUT_LINE('PF (10%)     : Rs. ' || v_pf);
    DBMS_OUTPUT.PUT_LINE('Gross Pay    : Rs. ' || v_gross);
    DBMS_OUTPUT.PUT_LINE('--------------------------------');

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No staff member found with SID = ' || v_sid);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
