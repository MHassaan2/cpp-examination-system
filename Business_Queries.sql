    -- 1. What are the names of students, the courses they are enrolled in, and their enrollment dates?
SELECT s.First_Name, s.Last_Name, c.Course_Name, e.Enrollment_Date
FROM Student s
INNER JOIN Enrollment e ON s.Student_ID = e.Student_ID
INNER JOIN Course c ON e.Course_ID = c.Course_ID;

-- 2. Which professors are currently not assigned to teach any courses?
SELECT p.Prof_First_Name, p.Prof_Last_Name, p.Prof_Email
FROM Professor p
LEFT JOIN Teaches t ON p.Prof_ID = t.Prof_ID
WHERE t.Course_ID IS NULL;

-- 3. List all courses with their department names, displaying the textbook for theory courses and software for lab courses.
SELECT c.Course_Name, d.Dept_Name, tc.Textbook, lc.Software
FROM Course c
INNER JOIN Department d ON c.Dept_ID = d.Dept_ID
LEFT JOIN TheoryCourse tc ON c.Course_ID = tc.Course_ID
LEFT JOIN LabCourse lc ON c.Course_ID = lc.Course_ID;

-- 4. Which courses have more than 1 student enrolled?
SELECT Course_ID, COUNT(Student_ID) AS Total_Students
FROM Enrollment
GROUP BY Course_ID
HAVING COUNT(Student_ID) > 1;

-- 5. Which departments offer an average of more than 2 credits per course?
SELECT Dept_ID, AVG(Credits) AS Average_Credits
FROM Course
GROUP BY Dept_ID
HAVING AVG(Credits) > 2;

-- 6. Which students are enrolled in courses taught by Professor Tariq Mahmood?
SELECT First_Name, Last_Name, Email
FROM Student
WHERE Student_ID IN (
    SELECT Student_ID
    FROM Enrollment
    WHERE Course_ID IN (
        SELECT Course_ID
        FROM Teaches
        WHERE Prof_ID IN (
            SELECT Prof_ID
            FROM Professor
            WHERE Prof_First_Name = 'Tariq' AND Prof_Last_Name = 'Mahmood'
        )
    )
);

-- 7. Which courses have at least one assignment scheduled?
SELECT c.Course_Name
FROM Course c
WHERE EXISTS (
    SELECT 1
    FROM Assignment a
    WHERE a.Course_ID = c.Course_ID
);

-- 8. Create a view that provides a comprehensive look at student performance, including student details, course names, and letter grades.
CREATE OR REPLACE VIEW StudentGradeView AS
SELECT s.First_Name || ' ' || s.Last_Name AS Student_Name,
       c.Course_Name,
       g.Percentage,
       gs.Letter_Grade
FROM Student s
INNER JOIN Enrollment e ON s.Student_ID = e.Student_ID
INNER JOIN Course c ON e.Course_ID = c.Course_ID
INNER JOIN Grade g ON e.Enroll_ID = g.Enroll_ID
INNER JOIN Grading_Scale gs ON g.Percentage = gs.Percentage;

-- 9. Create a trigger to verify that any inserted grade percentage exists in the Grading_Scale table before insertion.
CREATE OR REPLACE TRIGGER Check_Grade_Percentage
BEFORE INSERT ON Grade
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM Grading_Scale
    WHERE Percentage = :NEW.Percentage;
    
    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Invalid Percentage: Value does not exist in Grading_Scale.');
    END IF;
END;
/

-- 10. Which department has the highest total number of course credits currently enrolled by students?
SELECT d.Dept_Name, SUM(c.Credits) AS Total_Enrolled_Credits
FROM Department d
INNER JOIN Course c ON d.Dept_ID = c.Dept_ID
INNER JOIN Enrollment e ON c.Course_ID = e.Course_ID
GROUP BY d.Dept_Name
HAVING SUM(c.Credits) = (
    SELECT MAX(Sum_Credits)
    FROM (
        SELECT SUM(c2.Credits) AS Sum_Credits
        FROM Course c2
        INNER JOIN Enrollment e2 ON c2.Course_ID = e2.Course_ID
        GROUP BY c2.Dept_ID
    )
);