DECLARE
    v_bmi NUMBER;
    v_category VARCHAR2(50);
BEGIN
    calculate_bmi(70, 1.75, v_bmi, v_category);

    DBMS_OUTPUT.PUT_LINE('BMI: ' || v_bmi);
    DBMS_OUTPUT.PUT_LINE('Category: ' || v_category);
END;
/