DECLARE
    v_id       STUDENT_MARKS.Stud_ID%TYPE := &stud_id;
    v_name     STUDENT_MARKS.Stud_Name%TYPE;
    v_m1       STUDENT_MARKS.M1%TYPE;
    v_m2       STUDENT_MARKS.M2%TYPE;
    v_m3       STUDENT_MARKS.M3%TYPE;
    v_m4       STUDENT_MARKS.M4%TYPE;
    v_m5       STUDENT_MARKS.M5%TYPE;
    v_total    NUMBER(4);
    v_percent  NUMBER(5,2);
    v_grade    VARCHAR2(20);
BEGIN
    -- Fetch the student's marks
    SELECT Stud_Name, M1, M2, M3, M4, M5
    INTO   v_name, v_m1, v_m2, v_m3, v_m4, v_m5
    FROM   STUDENT_MARKS
    WHERE  Stud_ID = v_id;

    -- Calculate total and percentage (5 subjects, 100 marks each)
    v_total   := v_m1 + v_m2 + v_m3 + v_m4 + v_m5;
    v_percent := (v_total / 500) * 100;

    -- Determine grade
    IF v_percent >= 75 THEN
        v_grade := 'Distinction';
    ELSIF v_percent >= 60 THEN
        v_grade := 'First Class';
    ELSIF v_percent >= 50 THEN
        v_grade := 'Second Class';
    ELSIF v_percent >= 40 THEN
        v_grade := 'Pass Class';
    ELSE
        v_grade := 'Fail';
    END IF;

    -- Update the table with calculated values
    UPDATE STUDENT_MARKS
    SET    Total      = v_total,
           Percentage = v_percent,
           Grade      = v_grade
    WHERE  Stud_ID    = v_id;

    COMMIT;

    -- Display output
    DBMS_OUTPUT.PUT_LINE('------------- Student Result -------------');
    DBMS_OUTPUT.PUT_LINE('Student ID   : ' || v_id);
    DBMS_OUTPUT.PUT_LINE('Student Name : ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Marks        : ' || v_m1 || ', ' || v_m2 || ', ' || v_m3 || ', ' || v_m4 || ', ' || v_m5);
    DBMS_OUTPUT.PUT_LINE('Total        : ' || v_total || ' / 500');
    DBMS_OUTPUT.PUT_LINE('Percentage   : ' || v_percent || ' %');
    DBMS_OUTPUT.PUT_LINE('Grade        : ' || v_grade);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No student found with ID ' || v_id);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
