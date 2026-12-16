-- Q31. Remove the letter 'S' from the right hand side of the names in the Emp table.
SELECT RTRIM(ENAME, 'S') FROM EMP;

-- Q32. Display the hiredates of employees in the format: Second March of 1982 (DD Month "of" YYYY).
SELECT TO_CHAR(HIREDATE, 'DDspth Month "of" YYYY') FROM EMP;

-- Q33. (Translate function) Translate the digits of a number using a mapping, using the dual table.

SELECT TRANSLATE(7671234, 234567890, 'BCDEFGH') FROM dual;

-- Output: GFG1BCD
-- The TRANSLATE function is used for encryption and decryption.

 

-- Q34. In the Emp table, convert each name to the next character (using the translate function).

SELECT TRANSLATE(ENAME,
                 'ABCDEFGHIJKLMNOPQRSTUVWXYZ',
                 'BCDEFGHIJKLMNOPQRSTUVWXYZA')
FROM EMP;

 

-- Q35. Replace the job Manager with Chief Manager, Salesman with Marketing Executive and Clerk with Officer. Rest of the jobs remain the same. Use the Emp table (update with decode).

UPDATE EMP SET JOB = DECODE(JOB,
                            'MANAGER', 'CHIEF MANAGER',
                            'SALESMAN', 'MARKETING EXECUTIVE',
                            'CLERK', 'OFFICER',
                            JOB);



-- Q36. Using the decode function, change the name of the employees Jones to Johnny and Smith to Smudge. Rest of the names should remain the same.
UPDATE EMP SET ENAME = DECODE(ENAME,
                              'JONES', 'JOHNNY',
                              'SMITH', 'SMUDGE',
                              ENAME);

 

-- Q37. List the names of all doctors along with the names of the patients they are treating. (Or simply: show which doctor is treating which patient.)
SELECT d.doc_name, p.pat_name
FROM Doctor d
JOIN Patient p ON d.doc_id = p.doc_id;

 


-- Q38. Retrieve the doctor's ID and name, along with the patient's name and disease, for all patients who are being treated by doctors with an ID of 2 or 3.
SELECT d.doc_id, d.doc_name, p.pat_name, p.disease
FROM Doctor d
JOIN Patient p ON d.doc_id = p.doc_id
WHERE d.doc_id IN (2, 3);

 

-- Q39. Find the treating doctor's name, the disease, and the patient ID specifically for the patients whose IDs are 101, 102, or 103.
SELECT d.doc_name, p.disease, p.PAT_ID
FROM Doctor d
JOIN Patient p ON d.doc_id = p.doc_id
WHERE p.pat_id IN (101, 102, 103);

 






-- Q40. Find the area of a circle (area = πr²) using variables and constants. Store the result in a table.
CREATE TABLE results (radius NUMBER, area NUMBER);
DECLARE
  pi CONSTANT NUMBER(14,2) := 3.14;
  radius NUMBER(2);
  area NUMBER(14,2);
BEGIN
  radius := 3;
  area := pi * POWER(radius, 2);
  INSERT INTO results VALUES (radius, area);
  DBMS_OUTPUT.PUT_LINE('area is ' || area);
END;
/
