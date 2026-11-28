DECLARE
    -- Outer cursor: one row per department
    CURSOR c_dept IS
        SELECT DISTINCT Dno, Dname
        FROM   STAFF
        ORDER BY Dno;

    -- Parameterized cursor: staff of the department passed in
    CURSOR c_staff (p_dno STAFF.Dno%TYPE) IS
        SELECT SName, BasicPay
        FROM   STAFF
        WHERE  Dno = p_dno
        ORDER BY SName;

    v_medical     CONSTANT NUMBER := 500;
    v_da          NUMBER(10,2);
    v_hra         NUMBER(10,2);
    v_pf          NUMBER(10,2);
    v_gross       NUMBER(10,2);
    v_dept_basic  NUMBER(12,2);
    v_dept_gross  NUMBER(12,2);
    v_count       NUMBER := 0;
BEGIN
    FOR d IN c_dept LOOP
        v_count      := v_count + 1;
        v_dept_basic := 0;
        v_dept_gross := 0;

        DBMS_OUTPUT.PUT_LINE('Department : ' || d.Dno || ' - ' || d.Dname);
        DBMS_OUTPUT.PUT_LINE(RPAD('Name', 15) || RPAD('Basic Pay', 12) || 'Gross Pay');
        DBMS_OUTPUT.PUT_LINE('--------------------------------------');

        -- Cursor FOR loop with a parameter passed from the outer loop
        FOR s IN c_staff(d.Dno) LOOP
            v_da    := 0.50 * s.BasicPay;
            v_hra   := 0.15 * s.BasicPay;
            v_pf    := 0.10 * s.BasicPay;
            v_gross := s.BasicPay + (v_da + v_hra + v_medical) - v_pf;

            v_dept_basic := v_dept_basic + s.BasicPay;
            v_dept_gross := v_dept_gross + v_gross;

            DBMS_OUTPUT.PUT_LINE(RPAD(s.SName, 15) ||
                                 RPAD('Rs. ' || s.BasicPay, 12) ||
                                 'Rs. ' || v_gross);
        END LOOP;

        DBMS_OUTPUT.PUT_LINE('--------------------------------------');
        DBMS_OUTPUT.PUT_LINE(RPAD('Dept Total', 15) ||
                             RPAD('Rs. ' || v_dept_basic, 12) ||
                             'Rs. ' || v_dept_gross);
        DBMS_OUTPUT.PUT_LINE('======================================');
        DBMS_OUTPUT.PUT_LINE(' ');
    END LOOP;

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('No records found in the STAFF table.');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/