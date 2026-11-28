CREATE OR REPLACE FUNCTION SQUARE_NUM (
    p_num IN NUMBER
)
RETURN NUMBER
IS
    v_square NUMBER;
BEGIN
    v_square := p_num * p_num;
    RETURN v_square;
END SQUARE_NUM;
/