CREATE OR REPLACE PROCEDURE SEARCH_STAFF (
    p_sid    IN  STAFF.SID%TYPE,
    p_sname  OUT STAFF.SName%TYPE,
    p_status OUT VARCHAR2
)
IS
BEGIN
    SELECT SName
    INTO   p_sname
    FROM   STAFF
    WHERE  SID = p_sid;

    p_status := 'FOUND';

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        p_sname  := NULL;
        p_status := 'Error: No staff member found with SID = ' || p_sid;
    WHEN OTHERS THEN
        p_sname  := NULL;
        p_status := 'Error: ' || SQLERRM;
END SEARCH_STAFF;
/