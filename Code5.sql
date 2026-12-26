-- Q41. Change the salary of the employee 7369 by 10% (increase) if the salary is >= 2000, otherwise give 5% increment. If no employee is found, display 'no such employee'.
DECLARE
  a Emp.Sal%TYPE;
BEGIN
  SELECT Sal INTO a FROM EMP WHERE empno = 7369;
  IF a >= 2000 THEN
    UPDATE emp SET sal = sal * 1.10 WHERE empno = 7369;
  ELSE
    UPDATE emp SET sal = sal * 1.05 WHERE empno = 7369;
  END IF;
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('no such employee');
END;
/

 
-- Q42. (Simple loop) Display the area of a circle for increasing radius values, starting from 3, until the area exceeds 100.
DECLARE
  pi CONSTANT NUMBER(4,2) := 3.14;
  radius NUMBER(5);
  area NUMBER(7,2);
BEGIN
  radius := 3;
  LOOP
    area := pi * POWER(radius, 2);
    DBMS_OUTPUT.PUT_LINE('Area is ' || area);
    radius := radius + 1;
    EXIT WHEN area > 100;
  END LOOP;
END;
/

 


-- Q43. (FOR loop) Display the area of a circle for radius values 1 to 7.
DECLARE
  pi CONSTANT NUMBER(4,2) := 3.14;
  radius NUMBER(5);
  area NUMBER(7,2);
BEGIN
  radius := 3;
  FOR radius IN 1..7
  LOOP
    area := pi * POWER(radius, 2);
    DBMS_OUTPUT.PUT_LINE('Area is ' || area);
  END LOOP;
END;
/

 

-- Q44. (Cursor) Pick the radius values from radius_table one by one (table: radius_table, column: radius) and display the area of the circle for each.
DECLARE
  pi CONSTANT NUMBER(4,2) := 3.14;
  area NUMBER(5);
  CURSOR rad_cursor IS SELECT * FROM radius_table;
  rw rad_cursor%ROWTYPE;
BEGIN
  OPEN rad_cursor;
  LOOP
    FETCH rad_cursor INTO rw;
    EXIT WHEN rad_cursor%NOTFOUND;
    area := pi * POWER(rw.radius, 2);
    DBMS_OUTPUT.PUT_LINE('Area is ' || area);
  END LOOP;
  CLOSE rad_cursor;
END;
/

 

Q45. (Cursor using FOR loop) Display the area of the circle for each radius in radius_table using a cursor FOR loop.
DECLARE
  pi CONSTANT NUMBER(4,2) := 3.14;
  area NUMBER(5);
  CURSOR rad_cursor IS SELECT * FROM radius_table;
  rw rad_cursor%ROWTYPE;
BEGIN
  FOR rw IN rad_cursor
  LOOP
    area := pi * POWER(rw.radius, 2);
    DBMS_OUTPUT.PUT_LINE('Area is ' || area);
  END LOOP;
END;
/

