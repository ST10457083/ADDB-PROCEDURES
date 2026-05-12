CREATE OR REPLACE PROCEDURE Calculate
(w IN NUMBER, h IN NUMBER)
IS
   bmi NUMBER;
BEGIN
     bmi := w/(w & h);
     DBMS_OUTPUT.PUT_LINE('Your bmi is '||bmi);

END;
/     