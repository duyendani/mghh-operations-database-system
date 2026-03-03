--PART 3
--1. Return Name, Title, and Salary for workers that have a salary over 100,000. Order is not important.
SELECT name, title, salary FROM WORKERS 
WHERE salary > 100000;

--2. Return all attributes for horses that have a weight greater than or equal to 1800 and are Female.
SELECT * FROM horses
WHERE WEIGHT >= 1800 AND SEX = 'F';  --equal o string la dung dau = 

--3. Return the name and title of workers whose title starts with the word “Director”
SELECT name, title FROM WORKERS 
WHERE title LIKE 'Director%';

--4. Return all attributes for horses that have “r” as the second letter of their name
SELECT * FROM HORSES
WHERE name LIKE '_r%';    -- dau gach la 1 char ONLY

--5. Return the name and title for all workers that are no longer working for MGHH 
--(i.e., they have a value for the attribute TerminationDate).
SELECT name, title FROM WORKERS
WHERE TERMINATIONDATE IS NOT NULL; 

--PART 4
--1. Return the number of workers for each job title ordered alphabetically by job title.
SELECT title, count(*) AS "Number of Emps"
FROM WORKERS 
GROUP BY title
ORDER BY title;

--2. Find the average weight of horses for each value of Sex. Round the result to one decimal place.
SELECT sex, round(avg(weight),1) AS "Average Weight" FROM horses
GROUP BY sex;

--3. Find the number of horses of each color. Return the results so that the color with the most 
--horses is first, and the color with the fewest horses is last.
SELECT color, count(*) FROM horses
GROUP BY color
ORDER BY count(*) desc;

--4. Return the number of horses for each combination of color and sex. 
--Return the results alphabetically by color, then sex within color.
SELECT color, sex, count(*) FROM horses
GROUP BY color, sex
ORDER BY color, sex;

-- 5. Find the number of horses of each color for horses that are female and do not have spots. 
--Return the results so that the color with the most horses is first, and the color 
--with the fewest horses is last.
SELECT color, count(*) FROM HORSES
WHERE sex = 'F' AND spots = 'No'
GROUP BY color
ORDER BY count(*) DESC;

-- 6. Return the number of workers for each job title ordered alphabetically by job title. 
-- Do not include workers than have been fired 
--(i.e., those that have a value for the attribute “TerminationDate”)
SELECT title, count(*) AS "Number of Emps" FROM workers
WHERE terminationdate IS NULL
GROUP BY title
ORDER BY title;

-- 7. Return the number of stables for each barn that currently have a status of “Maintenance”
SELECT fkbarnid, count(*) FROM STABLES 
WHERE status = 'Maintenance'
GROUP BY FKBARNID;

-- 8. Return last names that are shared by two or more customers. 
--Order the results so the most popular last name is first. 
SELECT lname, count(*) FROM customers
GROUP BY lname
HAVING count(lname) >= 2
ORDER BY count(*) desc;

-- 9. List each job title and the average salary, rounded to zero decimal places, minimum salary, 
-- maximum salary, and number of employees for each job title. 
-- Order the results with the highest salary at the top.
SELECT title, round(avg(salary),0) as "AVGSALARY", round(min(salary)) AS "MINSALARY", 
round(max(salary)) AS "MAXSALARY", count(*) AS "EMPLOYEES" FROM WORKERS 
GROUP BY title
ORDER BY AVGSALARY DESC, MINSALARY DESC, MAXSALARY DESC;

-- 10. Return the total number of horses in the database, as well as the number of horses 
-- that are owned by someone. You may only use the data in the “horses” table 
--(do not do a join to the customers table).
SELECT COUNT(*) AS "Total Horses", COUNT(owner) AS "Owned Horses"
FROM horses;

--PART 5
-- 1. Return the name of the horse and first name, last name, and phone number of the owner 
--for all Female horses whose owner’s phone number is in the (615) area code. 
--Order by the horse’s name.
SELECT H.name, C.fname, C.lname, C.phone
FROM horses H INNER JOIN customers C
ON H.owner = C.username
WHERE C.phone LIKE '(615)%' AND H.sex = 'F'
ORDER BY H.name;

--2. Return the course name and name of the instructor for all courses offered in Summer of 2024
select T. coursename, W.name, C.term, C.year
from topics T join courses C
on T.topiccode = C.fktopiccode
join workers W
on C.fkempid = W.empid
WHERE C.term = 'Summer' AND C.year = 2024;

--3. Return the number of horses owned by each customer than owns more than 4 horses. 
--Order by county of horses in descending order.
SELECT C.username, C.fname, C.lname, count(*)
FROM customers C join horses H
ON C.username = H.owner
GROUP BY C.username, C.fname, C.lname
HAVING count(*) > 4
ORDER BY count(*) DESC;

--4. For each certificate, list all the workers that hold that certificate. 
--List all certificates even if no workers have them 
--(Note: there are 54 rows returned, only the first 10 are shown here)
select C.certname, W.name, W.title
from certifications C LEFT OUTER join workercert WC 
on C.certid = WC.fkcertid
LEFT OUTER join workers W
on WC.fkempid = W.empid;

--5. Using a recursive join, generate this org chart. 
--Only include employees that are currently working for MGHH.
SELECT M.name AS "Manager Name", E.name AS "Employee"
FROM workers M INNER JOIN workers E
ON M.empid = E.supervisor				--foreign key = primary key
WHERE M.terminationdate IS NULL AND E.terminationdate IS NULL;
--Because supervisor is the foreign key in employee, and empid is the primary key in manager

--6.  Return horse name, medication name, dose, and frequency for all horses that have been ordered 
--to take a “Dewormer” medication. Order alphabetically by medication name, then horse name.
select H.name, M.medname, O.dose, O.frequency
from horses H join orders O
on H.name = O.ord_horsename
join medications M
on O.ord_medcode = M.medcode
WHERE M.classification = 'Dewormer'
ORDER BY M.medname, H.name;

--7.  Return the name of all workers that teach a class and are also assigned to 
--oversee one or more barns.
select DISTINCT W.name 
from workers W join courses C
on W.empid = C.fkempid
join workerbarn WB			--If the join finds a match, it means they are assigned to one or more barns
on W.empid = WB.fkempid;

--PART 6
--1. Return the Name, spots, color, and username of the owner for horses 
-- that are the color Red and have spots using an “AND” operator in your WHERE statement.
SELECT name, spots, color, owner FROM HORSES 
WHERE color = 'Red' AND spots = 'Yes';

--2. Return the Name, spots, color, and username of the owner for horses 
--that are the color Red and have spots using a set operation.
SELECT name, spots, color, owner
FROM horses
WHERE color = 'Red'

INTERSECT

SELECT name, spots, color, owner
FROM horses
WHERE spots = 'Yes';

--3. Return the Name, spots, color, and username of the owner for horses that 
--are the color Red and have spots using a subquery
SELECT name, spots, color, owner
FROM horses 
WHERE name IN (SELECT name FROM horses WHERE color = 'Red' AND spots = 'Yes');

--4. Find all workers who are teaching a class but do not have the teaching certification. Use a subquery.
SELECT DISTINCT W.name
FROM workers W JOIN courses C
ON W.empid = C.fkempid
WHERE W.empid NOT IN (
	SELECT WC.fkempid
	FROM workercert WC JOIN certifications CF
	ON WC.fkcertid = CF.certid
	WHERE CF.certname = 'Teaching'
);

--5. Find all workers who are teaching a class but do not have the teaching certification. 
--Use the MINUS set operation.
SELECT DISTINCT W.name
FROM workers W JOIN courses C
ON W.empid = C.fkempid

MINUS

SELECT W.name
FROM workers W JOIN workercert WC
ON W.empid = WC.fkempid
JOIN certifications CF
ON WC.fkcertid = CF.certid
WHERE CF.certname = 'Teaching';

--6. Return all customers than have not enrolled in a course using a subquery
SELECT * FROM customers 
WHERE username NOT IN (select fkusername FROM coursecustomer);

SELECT * FROM customers C
WHERE NOT EXISTS (
  SELECT fkusername
  FROM coursecustomer CC
  WHERE CC.fkusername = C.username
);


--7. Return all customers than have not enrolled in a course using an outer join
SELECT C.username, C.fname, C.lname, C.phone
FROM customers C
LEFT OUTER JOIN CourseCustomer CC ON C.username = CC.FKUsername
WHERE CC.FKCourseID IS NULL;


--8. Return the username of all customers than have not enrolled in a course using a set operation
SELECT username FROM customers
MINUS
SELECT fkusername FROM coursecustomer;

SELECT DISTINCT username 
FROM customers
MINUS
SELECT DISTINCT fkusername 
FROM coursecustomer;


--PART 7
--1. Return each worker’s name as it is stored in the database, and the name formatted as 
--“Lastname, Firstname” for workers that have a title “Ranch Hand”
SELECT name, substr(name, instr(name, ' ')+1) || ','
|| ' ' || substr(name, 1, instr(name, ' ')-1) AS "Formatted Name"
FROM workers
WHERE title = 'Ranch Hand';


--2. Return the number of customers for each area code 
--(note: the area code is the first part of the phone number found in parentheses). 
--Return the results with the most popular area code first.
SELECT substr(phone,2,3) AS "AREACODE", count(*)
FROM customers
GROUP BY substr(phone,2,3)
ORDER BY count(*) DESC;


--3. Return the names of all worker along with their phone number formatted as (xxx) xxx-xxxx.,
SELECT name, '(' || substr(phone,1,3) || ')' || ' ' || substr(phone,4,3)
|| '-' || substr(phone,7,4) AS "FORMATTEDPHONE"
FROM workers

--4. Return the number of races held in each state
SELECT substr(location, instr(location, ',')+1) AS "STATE", count(*)
FROM RACES
GROUP BY substr(location, instr(location, ',')+1)
ORDER BY count(*);

--5. Return the first and last name and a “masked” version of their phone number than shows 
--only the last four digits, like this: (***) ***-1234 for customers 
--with a last name that starts with A or R.
select fname, lname, '(***) ***-' || substr(phone, instr(phone, '-')+1) as "MASK"
from customers
where lname like 'A%' OR lname LIKE 'R%';


--PART 8
--1. Find the average number of workers assigned to each type of barn.
-- Order by the average number of workers in descending order. Round to two decimal places.
SELECT B.description, ROUND(AVG(WC.num_workers), 2) AS "Average Workers"
FROM barns B
JOIN (
    SELECT FKBARNID, COUNT(fkempid) AS num_workers
    FROM workerbarn
    GROUP BY FKBARNID
    ) WC 
ON B.barnid = WC.FKBARNID
GROUP BY B.description
ORDER BY "Average Workers" DESC;

--2
SELECT LPAD(' ', 2 * (LEVEL-1))  || name AS "Org Chart", title
FROM workers
WHERE terminationdate IS NULL
START WITH supervisor IS NULL
CONNECT BY PRIOR empid = supervisor;

--3
SELECT empid, name, TO_CHAR(hiredate, 'MM/DD/YYYY') AS "Hired On",
  ROUND(MONTHS_BETWEEN(SYSDATE, hiredate)/12, 1) AS "Years Employed"
FROM workers
WHERE terminationdate IS NULL;


--5
SELECT 
  H.name, 
  C.fname || ' ' || C.lname AS "Owner", 
  HR.year, 
  HR.place, 
  R.racename
FROM horses H
JOIN HorseRaces HR ON H.name = HR.FKHorseName
JOIN races R ON HR.FKRaceID = R.raceid
LEFT OUTER JOIN customers C ON H.owner = C.username
WHERE HR.place IN ('1', '2', '3') AND HR.year = 2021
ORDER BY R.racename, TO_NUMBER(HR.place);


--6
SELECT 
  C.username, 
  C.fname, 
  C.lname, 
  COUNT(*) AS "Top10Finishes"
FROM customers C
JOIN horses H ON C.username = H.owner
JOIN horseraces HR ON H.name = HR.fkhorsename
WHERE TO_NUMBER(HR.place) <= 10
GROUP BY C.username, C.fname, C.lname;

--8
SELECT c.fname || ' ' || c.lname AS owner, COUNT(*) AS "Top10 Finishes"
FROM customers c
JOIN horses h ON c.username = h.owner
JOIN horseraces r ON h.name = r.FKHorseName
WHERE r.place IS NOT NULL AND TO_NUMBER(r.place) <= 10
GROUP BY c.fname || ' ' || c.lname
ORDER BY "Top10 Finishes" DESC;

--4
SELECT T.CourseName, W.Name AS Instructor, W.Title AS JobTitle, C.Term || ' ' || C.Year AS Term,
C.SizeLimit,COUNT(CC.FKUsername) AS Enrollment,
TO_CHAR(ROUND(COUNT(CC.FKUsername) * 100.0 / C.SizeLimit)) || '%' AS PercentFull
FROM Courses C
JOIN Workers W ON C.FKEmpID = W.EmpID
JOIN Topics T ON C.FKTopicCode = T.TopicCode
LEFT JOIN CourseCustomer CC ON C.CourseID = CC.FKCourseID
GROUP BY T.CourseName, W.Name, W.Title, C.Term, C.Year, C.SizeLimit
ORDER BY C.Term, T.CourseName;





