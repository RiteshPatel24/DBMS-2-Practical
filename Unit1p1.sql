DECLARE
    v_principal   NUMBER(12,2) := 50000;   -- Loan amount
    v_rate        NUMBER(5,2)  := 8.5;     -- Annual interest rate (%)
    v_years       NUMBER(3)    := 3;       -- Number of years
    v_interest    NUMBER(12,2);
    v_total       NUMBER(12,2);
BEGIN
    -- Calculate simple interest
    v_interest := (v_principal * v_rate * v_years) / 100;

    -- Calculate total amount payable
    v_total := v_principal + v_interest;

    -- Display output
    DBMS_OUTPUT.PUT_LINE('--------- Simple Interest Calculation ---------');
    DBMS_OUTPUT.PUT_LINE('Loan Amount (Principal) : ' || v_principal);
    DBMS_OUTPUT.PUT_LINE('Annual Interest Rate (%): ' || v_rate);
    DBMS_OUTPUT.PUT_LINE('Number of Years         : ' || v_years);
    DBMS_OUTPUT.PUT_LINE('Simple Interest         : ' || v_interest);
    DBMS_OUTPUT.PUT_LINE('Total Amount Payable    : ' || v_total);
END;
/
