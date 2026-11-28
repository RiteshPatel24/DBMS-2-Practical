CREATE OR REPLACE TRIGGER trg_staff_weekend
BEFORE INSERT OR UPDATE OR DELETE ON STAFF
DECLARE
    v_day VARCHAR2(10);
BEGIN
    -- Language-independent day name
    v_day := TRIM(TO_CHAR(SYSDATE, 'DAY', 'NLS_DATE_LANGUAGE=ENGLISH'));

    IF v_day IN ('SATURDAY', 'SUNDAY') THEN
        RAISE_APPLICATION_ERROR(-20003,
            'Access to the STAFF table is not allowed on weekends (' || v_day || ').');
    END IF;
END trg_staff_weekend;
/