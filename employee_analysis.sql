USE practice_db; 
SHOW TABLES ; 
SELECT * FROM employee ; 
DESCRIBE employee ; 
SELECT COUNT(*) AS total_employees FROM employee ; 
SELECT City , COUNT(*) AS employee_count FROM employee GROUP BY City ;
-- ============================================
-- EMPLOYEE DATA ANALYSIS PROJECT
-- Database: practice_db
-- Table: employee
-- ============================================

USE practice_db;


-- ============================================
-- 1. VIEW ALL EMPLOYEE DATA
-- ============================================

SELECT *
FROM employee;


-- ============================================
-- 2. VIEW TABLE STRUCTURE
-- ============================================

DESCRIBE employee;


-- ============================================
-- 3. TOTAL NUMBER OF EMPLOYEES
-- ============================================

SELECT COUNT(*) AS total_employees
FROM employee;


-- ============================================
-- 4. EMPLOYEES BY CITY
-- ============================================

SELECT City, COUNT(*) AS employee_count
FROM employee
GROUP BY City;


-- ============================================
-- 5. EMPLOYEES BY EDUCATION
-- ============================================

SELECT Education, COUNT(*) AS employee_count
FROM employee
GROUP BY Education;


-- ============================================
-- 6. EMPLOYEES BY GENDER
-- ============================================

SELECT Gender, COUNT(*) AS employee_count
FROM employee
GROUP BY Gender;


-- ============================================
-- 7. EMPLOYEES BY PAYMENT TIER
-- ============================================

SELECT PaymentTier, COUNT(*) AS employee_count
FROM employee
GROUP BY PaymentTier;


-- ============================================
-- 8. EMPLOYEES BY JOINING YEAR
-- ============================================

SELECT JoiningYear, COUNT(*) AS employee_count
FROM employee
GROUP BY JoiningYear
ORDER BY JoiningYear;


-- ============================================
-- 9. EMPLOYEES BY BENCH STATUS
-- ============================================

SELECT EverBenched, COUNT(*) AS employee_count
FROM employee
GROUP BY EverBenched;


-- ============================================
-- 10. EMPLOYEES BY LEAVE STATUS
-- ============================================

SELECT LeaveOrNot, COUNT(*) AS employee_count
FROM employee
GROUP BY LeaveOrNot;


-- ============================================
-- 11. AVERAGE AGE OF EMPLOYEES
-- ============================================

SELECT AVG(Age) AS average_age
FROM employee;


-- ============================================
-- 12. MINIMUM AND MAXIMUM AGE
-- ============================================

SELECT
    MIN(Age) AS minimum_age,
    MAX(Age) AS maximum_age
FROM employee;


-- ============================================
-- 13. AVERAGE EXPERIENCE
-- ============================================

SELECT AVG(ExperienceInCurrentDomain) AS average_experience
FROM employee;


-- ============================================
-- 14. MINIMUM AND MAXIMUM EXPERIENCE
-- ============================================

SELECT
    MIN(ExperienceInCurrentDomain) AS minimum_experience,
    MAX(ExperienceInCurrentDomain) AS maximum_experience
FROM employee;


-- ============================================
-- 15. EMPLOYEES OLDER THAN 30
-- ============================================

SELECT *
FROM employee
WHERE Age > 30;


-- ============================================
-- 16. EMPLOYEES WITH PAYMENT TIER 1
-- ============================================

SELECT *
FROM employee
WHERE PaymentTier = 1;


-- ============================================
-- 17. EMPLOYEES FROM BANGALORE
-- ============================================

SELECT *
FROM employee
WHERE City = 'Bangalore';


-- ============================================
-- 18. EMPLOYEES WHO HAVE BEEN BENCHED
-- ============================================

SELECT *
FROM employee
WHERE EverBenched = 'Yes';


-- ============================================
-- 19. EMPLOYEES WHO HAVE NOT BEEN BENCHED
-- ============================================

SELECT *
FROM employee
WHERE EverBenched = 'No';


-- ============================================
-- 20. EMPLOYEES WHO LEFT THE COMPANY
-- ============================================

SELECT *
FROM employee
WHERE LeaveOrNot = 1;


-- ============================================
-- 21. EMPLOYEES WHO DID NOT LEAVE
-- ============================================

SELECT *
FROM employee
WHERE LeaveOrNot = 0;


-- ============================================
-- 22. EMPLOYEES BETWEEN AGE 25 AND 35
-- ============================================

SELECT *
FROM employee
WHERE Age BETWEEN 25 AND 35;


-- ============================================
-- 23. EMPLOYEES WITH EXPERIENCE GREATER THAN 3 YEARS
-- ============================================

SELECT *
FROM employee
WHERE ExperienceInCurrentDomain > 3;


-- ============================================
-- 24. EMPLOYEES JOINED AFTER 2017
-- ============================================

SELECT *
FROM employee
WHERE JoiningYear > 2017;


-- ============================================
-- 25. SORT EMPLOYEES BY AGE - ASCENDING
-- ============================================

SELECT *
FROM employee
ORDER BY Age ASC;


-- ============================================
-- 26. SORT EMPLOYEES BY AGE - DESCENDING
-- ============================================

SELECT *
FROM employee
ORDER BY Age DESC;


-- ============================================
-- 27. SORT BY EXPERIENCE - DESCENDING
-- ============================================

SELECT *
FROM employee
ORDER BY ExperienceInCurrentDomain DESC;


-- ============================================
-- 28. CITY-WISE EMPLOYEE COUNT
-- ============================================

SELECT City, COUNT(*) AS employee_count
FROM employee
GROUP BY City
ORDER BY employee_count DESC;


-- ============================================
-- 29. GENDER-WISE EMPLOYEE COUNT
-- ============================================

SELECT Gender, COUNT(*) AS employee_count
FROM employee
GROUP BY Gender
ORDER BY employee_count DESC;


-- ============================================
-- 30. PAYMENT TIER-WISE EMPLOYEE COUNT
-- ============================================

SELECT PaymentTier, COUNT(*) AS employee_count
FROM employee
GROUP BY PaymentTier
ORDER BY employee_count DESC;


-- ============================================
-- 31. CITY-WISE AVERAGE AGE
-- ============================================

SELECT City, AVG(Age) AS average_age
FROM employee
GROUP BY City;


-- ============================================
-- 32. CITY-WISE AVERAGE EXPERIENCE
-- ============================================

SELECT City, AVG(ExperienceInCurrentDomain) AS average_experience
FROM employee
GROUP BY City;


-- ============================================
-- 33. CITIES HAVING MORE THAN 100 EMPLOYEES
-- ============================================

SELECT City, COUNT(*) AS employee_count
FROM employee
GROUP BY City
HAVING COUNT(*) > 100;


-- ============================================
-- 34. PAYMENT TIERS HAVING MORE THAN 100 EMPLOYEES
-- ============================================

SELECT PaymentTier, COUNT(*) AS employee_count
FROM employee
GROUP BY PaymentTier
HAVING COUNT(*) > 100;


-- ============================================
-- 35. YEAR-WISE EMPLOYEE COUNT
-- ============================================

SELECT JoiningYear, COUNT(*) AS employee_count
FROM employee
GROUP BY JoiningYear
ORDER BY JoiningYear ASC;


-- ============================================
-- 36. YEAR-WISE LEAVE COUNT
-- ============================================

SELECT JoiningYear, COUNT(*) AS employees_left
FROM employee
WHERE LeaveOrNot = 1
GROUP BY JoiningYear
ORDER BY JoiningYear;


-- ============================================
-- 37. CITY-WISE EMPLOYEES WHO LEFT
-- ============================================

SELECT City, COUNT(*) AS employees_left
FROM employee
WHERE LeaveOrNot = 1
GROUP BY City
ORDER BY employees_left DESC;


-- ============================================
-- 38. PAYMENT TIER AND LEAVE STATUS
-- ============================================

SELECT PaymentTier, LeaveOrNot, COUNT(*) AS employee_count
FROM employee
GROUP BY PaymentTier, LeaveOrNot
ORDER BY PaymentTier, LeaveOrNot;


-- ============================================
-- 39. GENDER AND LEAVE STATUS
-- ============================================

SELECT Gender, LeaveOrNot, COUNT(*) AS employee_count
FROM employee
GROUP BY Gender, LeaveOrNot;


-- ============================================
-- 40. EDUCATION AND LEAVE STATUS
-- ============================================

SELECT Education, LeaveOrNot, COUNT(*) AS employee_count
FROM employee
GROUP BY Education, LeaveOrNot;


-- ============================================
-- END OF PROJECT
-- ============================================