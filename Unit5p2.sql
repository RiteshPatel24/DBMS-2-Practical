CREATE OR REPLACE TRIGGER trg_staff_to_newstaff
AFTER INSERT ON STAFF
FOR EACH ROW
BEGIN
    INSERT INTO NEWSTAFF (SID, SName, Dno, Dname, Gender, Age, BasicPay)
    VALUES (:NEW.SID, :NEW.SName, :NEW.Dno, :NEW.Dname,
            :NEW.Gender, :NEW.Age, :NEW.BasicPay);

    DBMS_OUTPUT.PUT_LINE('Trigger fired: record of ' || :NEW.SName ||
                         ' (SID ' || :NEW.SID || ') copied to NEWSTAFF.');
END trg_staff_to_newstaff;
/