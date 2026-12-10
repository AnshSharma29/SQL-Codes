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



