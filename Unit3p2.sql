DECLARE
    v_dno      STAFF.Dno%TYPE;
    v_count    NUMBER := 0;

    -- User-defined exception
    DEPT_NOT_AVAILABLE EXCEPTION;

    -- Parameterized cursor for the given department
    CURSOR c_staff (p_dno STAFF.Dno%TYPE) IS
        SELECT SID, SName, Dno, Dname, Gender, Age, BasicPay
        FROM   STAFF
        WHERE  Dno = p_dno;
BEGIN
    -- Accept department number from the user
    v_dno := &dno;

    -- Cursor FOR loop: copy each row into STAFF_BACKUP
    FOR rec IN c_staff(v_dno) LOOP
        INSERT INTO STAFF_BACKUP
        VALUES (rec.SID, rec.SName, rec.Dno, rec.Dname,
                rec.Gender, rec.Age, rec.BasicPay);

        v_count := v_count + 1;
        DBMS_OUTPUT.PUT_LINE('Backed up: ' || rec.SID || ' - ' || rec.SName);
    END LOOP;

    -- No rows fetched means the department has no records
    IF v_count = 0 THEN
        RAISE DEPT_NOT_AVAILABLE;
    END IF;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('--------------------------------');
    DBMS_OUTPUT.PUT_LINE(v_count || ' record(s) inserted into STAFF_BACKUP for department ' || v_dno);

EXCEPTION
    WHEN DEPT_NOT_AVAILABLE THEN
        DBMS_OUTPUT.PUT_LINE('Error: DEPT_NOT_AVAILABLE - no staff records found for department number ' || v_dno);
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/