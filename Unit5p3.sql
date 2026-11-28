CREATE OR REPLACE TRIGGER trg_staff_update_backup
AFTER UPDATE ON STAFF
FOR EACH ROW
BEGIN
    INSERT INTO NEWSTAFF (SID, SName, Dno, Dname, Gender, Age, BasicPay)
    VALUES (:OLD.SID, :OLD.SName, :OLD.Dno, :OLD.Dname,
            :OLD.Gender, :OLD.Age, :OLD.BasicPay);

    DBMS_OUTPUT.PUT_LINE('Trigger fired: old record of ' || :OLD.SName ||
                         ' (SID ' || :OLD.SID || ') saved to NEWSTAFF. ' ||
                         'Old BasicPay = ' || :OLD.BasicPay ||
                         ', New BasicPay = ' || :NEW.BasicPay);
END trg_staff_update_backup;
/