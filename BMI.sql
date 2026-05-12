SET SERVEROUTPUT ON;

DECLARE
  v_weight_kg   NUMBER := 70;  
  v_height_m    NUMBER := 1.75; 
  v_bmi         NUMBER;
  v_category    VARCHAR2(30);
BEGIN
  IF v_weight_kg <= 0 OR v_height_m <= 0 THEN
    DBMS_OUTPUT.PUT_LINE('Error: Weight and height must be positive numbers.');
    RETURN;
  END IF;

  v_bmi := v_weight_kg / (v_height_m * v_height_m);

  IF v_bmi < 18.5 THEN
    v_category := 'Underweight';
  ELSIF v_bmi < 25 THEN
    v_category := 'Normal weight';
  ELSIF v_bmi < 30 THEN
    v_category := 'Overweight';
  ELSE
    v_category := 'Obesity';
  END IF;

  DBMS_OUTPUT.PUT_LINE('Weight (kg): ' || v_weight_kg);
  DBMS_OUTPUT.PUT_LINE('Height (m):  ' || v_height_m);
  DBMS_OUTPUT.PUT_LINE('BMI:         ' || TO_CHAR(ROUND(v_bmi, 2)));
  DBMS_OUTPUT.PUT_LINE('Category:    ' || v_category);
END;