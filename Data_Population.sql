-- 1. Parent Table: Zip_Location
INSERT INTO Zip_Location (Zip_Code, City, State) VALUES (44000, 'Islamabad', 'Federal Capital');
INSERT INTO Zip_Location (Zip_Code, City, State) VALUES (54000, 'Lahore', 'Punjab');
INSERT INTO Zip_Location (Zip_Code, City, State) VALUES (74200, 'Karachi', 'Sindh');
INSERT INTO Zip_Location (Zip_Code, City, State) VALUES (25000, 'Peshawar', 'Khyber Pakhtunkhwa');
INSERT INTO Zip_Location (Zip_Code, City, State) VALUES (87300, 'Quetta', 'Balochistan');
INSERT INTO Zip_Location (Zip_Code, City, State) VALUES (38000, 'Faisalabad', 'Punjab');    
INSERT INTO Zip_Location (Zip_Code, City, State) VALUES (51310, 'Sialkot', 'Punjab');
INSERT INTO Zip_Location (Zip_Code, City, State) VALUES (46000, 'Rawalpindi', 'Punjab');
INSERT INTO Zip_Location (Zip_Code, City, State) VALUES (60000, 'Multan', 'Punjab');
INSERT INTO Zip_Location (Zip_Code, City, State) VALUES (63100, 'Bahawalpur', 'Punjab');

-- 2. Parent Table: Department
INSERT INTO Department (Dept_ID, Dept_Name, Dept_Location) VALUES ('D1', 'Computer Science', 'Al-Khawarizmi Block');
INSERT INTO Department (Dept_ID, Dept_Name, Dept_Location) VALUES ('D2', 'Electrical Engineering', 'Jinnah Block');
INSERT INTO Department (Dept_ID, Dept_Name, Dept_Location) VALUES ('D3', 'Mechanical Engineering', 'Iqbal Block');
INSERT INTO Department (Dept_ID, Dept_Name, Dept_Location) VALUES ('D4', 'Civil Engineering', 'Sir Syed Block');
INSERT INTO Department (Dept_ID, Dept_Name, Dept_Location) VALUES ('D5', 'Business Administration', 'Edhi Block');
INSERT INTO Department (Dept_ID, Dept_Name, Dept_Location) VALUES ('D6', 'Physics', 'Salam Block');
INSERT INTO Department (Dept_ID, Dept_Name, Dept_Location) VALUES ('D7', 'Mathematics', 'Razi Block');
INSERT INTO Department (Dept_ID, Dept_Name, Dept_Location) VALUES ('D8', 'English Literature', 'Faiz Block');
INSERT INTO Department (Dept_ID, Dept_Name, Dept_Location) VALUES ('D9', 'Islamic Studies', 'Ghazali Block');
INSERT INTO Department (Dept_ID, Dept_Name, Dept_Location) VALUES ('D10', 'Software Engineering', 'Turing Block');

-- 3. Parent Table: Semester
INSERT ALL
    INTO Semester (Semester_ID, Name, Start_Date, End_Date, Semester_Year) VALUES (1, 'Fall 2022', TO_DATE('2022-09-01', 'YYYY-MM-DD'), TO_DATE('2023-01-15', 'YYYY-MM-DD'), 2022)
    INTO Semester (Semester_ID, Name, Start_Date, End_Date, Semester_Year) VALUES (2, 'Spring 2023', TO_DATE('2023-02-01', 'YYYY-MM-DD'), TO_DATE('2023-06-15', 'YYYY-MM-DD'), 2023)
    INTO Semester (Semester_ID, Name, Start_Date, End_Date, Semester_Year) VALUES (3, 'Fall 2023', TO_DATE('2023-09-01', 'YYYY-MM-DD'), TO_DATE('2024-01-15', 'YYYY-MM-DD'), 2023)
    INTO Semester (Semester_ID, Name, Start_Date, End_Date, Semester_Year) VALUES (4, 'Spring 2024', TO_DATE('2024-02-01', 'YYYY-MM-DD'), TO_DATE('2024-06-15', 'YYYY-MM-DD'), 2024)
    INTO Semester (Semester_ID, Name, Start_Date, End_Date, Semester_Year) VALUES (5, 'Fall 2024', TO_DATE('2024-09-01', 'YYYY-MM-DD'), TO_DATE('2025-01-15', 'YYYY-MM-DD'), 2024)
    INTO Semester (Semester_ID, Name, Start_Date, End_Date, Semester_Year) VALUES (6, 'Spring 2025', TO_DATE('2025-02-01', 'YYYY-MM-DD'), TO_DATE('2025-06-15', 'YYYY-MM-DD'), 2025)
    INTO Semester (Semester_ID, Name, Start_Date, End_Date, Semester_Year) VALUES (7, 'Fall 2025', TO_DATE('2025-09-01', 'YYYY-MM-DD'), TO_DATE('2026-01-15', 'YYYY-MM-DD'), 2025)
    INTO Semester (Semester_ID, Name, Start_Date, End_Date, Semester_Year) VALUES (8, 'Spring 2026', TO_DATE('2026-02-01', 'YYYY-MM-DD'), TO_DATE('2026-06-15', 'YYYY-MM-DD'), 2026)
    INTO Semester (Semester_ID, Name, Start_Date, End_Date, Semester_Year) VALUES (9, 'Fall 2026', TO_DATE('2026-09-01', 'YYYY-MM-DD'), TO_DATE('2027-01-15', 'YYYY-MM-DD'), 2026)
    INTO Semester (Semester_ID, Name, Start_Date, End_Date, Semester_Year) VALUES (10, 'Spring 2027', TO_DATE('2027-02-01', 'YYYY-MM-DD'), TO_DATE('2027-06-15', 'YYYY-MM-DD'), 2027)
SELECT 1 FROM dual;

-- 4. Parent Table: Classroom
INSERT ALL
    INTO Classroom (Room_ID, Building, Capacity) VALUES (1, 'Main Building', 50)
    INTO Classroom (Room_ID, Building, Capacity) VALUES (2, 'Main Building', 50)
    INTO Classroom (Room_ID, Building, Capacity) VALUES (3, 'Science Wing', 60)
    INTO Classroom (Room_ID, Building, Capacity) VALUES (4, 'Science Wing', 60)
    INTO Classroom (Room_ID, Building, Capacity) VALUES (5, 'Humanities Wing', 40)
    INTO Classroom (Room_ID, Building, Capacity) VALUES (6, 'Humanities Wing', 40)
    INTO Classroom (Room_ID, Building, Capacity) VALUES (7, 'Annex Building', 100)
    INTO Classroom (Room_ID, Building, Capacity) VALUES (8, 'Annex Building', 100)
    INTO Classroom (Room_ID, Building, Capacity) VALUES (9, 'Lab Complex', 30)
    INTO Classroom (Room_ID, Building, Capacity) VALUES (10, 'Lab Complex', 30)
SELECT 1 FROM dual;

-- 5. Parent Table: Grading_Scale
INSERT ALL
    INTO Grading_Scale (Percentage, Letter_Grade) VALUES (90, 'A+')
    INTO Grading_Scale (Percentage, Letter_Grade) VALUES (85, 'A')
    INTO Grading_Scale (Percentage, Letter_Grade) VALUES (80, 'A-')
    INTO Grading_Scale (Percentage, Letter_Grade) VALUES (75, 'B+')
    INTO Grading_Scale (Percentage, Letter_Grade) VALUES (70, 'B')
    INTO Grading_Scale (Percentage, Letter_Grade) VALUES (65, 'B-')
    INTO Grading_Scale (Percentage, Letter_Grade) VALUES (60, 'C+')
    INTO Grading_Scale (Percentage, Letter_Grade) VALUES (55, 'C')
    INTO Grading_Scale (Percentage, Letter_Grade) VALUES (50, 'D')
    INTO Grading_Scale (Percentage, Letter_Grade) VALUES (0, 'F')
SELECT 1 FROM dual;

-- 6. Child Table: Professor
INSERT ALL
    INTO Professor (Prof_ID, Prof_First_Name, Prof_Last_Name, Prof_Email, Dept_ID) VALUES (1, 'Tariq', 'Mahmood', 'tariq.m@nu.edu.pk', 1)
    INTO Professor (Prof_ID, Prof_First_Name, Prof_Last_Name, Prof_Email, Dept_ID) VALUES (2, 'Ayesha', 'Khan', 'ayesha.k@nu.edu.pk', 2)
    INTO Professor (Prof_ID, Prof_First_Name, Prof_Last_Name, Prof_Email, Dept_ID) VALUES (3, 'Bilal', 'Ahmed', 'bilal.a@nu.edu.pk', 3)
    INTO Professor (Prof_ID, Prof_First_Name, Prof_Last_Name, Prof_Email, Dept_ID) VALUES (4, 'Sana', 'Fatima', 'sana.f@nu.edu.pk', 4)
    INTO Professor (Prof_ID, Prof_First_Name, Prof_Last_Name, Prof_Email, Dept_ID) VALUES (5, 'Kamran', 'Akmal', 'kamran.a@nu.edu.pk', 5)
    INTO Professor (Prof_ID, Prof_First_Name, Prof_Last_Name, Prof_Email, Dept_ID) VALUES (6, 'Hina', 'Rabbani', 'hina.r@nu.edu.pk', 6)
    INTO Professor (Prof_ID, Prof_First_Name, Prof_Last_Name, Prof_Email, Dept_ID) VALUES (7, 'Faisal', 'Qureshi', 'faisal.q@nu.edu.pk', 7)
    INTO Professor (Prof_ID, Prof_First_Name, Prof_Last_Name, Prof_Email, Dept_ID) VALUES (8, 'Saad', 'Baig', 'saad.b@nu.edu.pk', 8)
    INTO Professor (Prof_ID, Prof_First_Name, Prof_Last_Name, Prof_Email, Dept_ID) VALUES (9, 'Nida', 'Yasir', 'nida.y@nu.edu.pk', 9)
    INTO Professor (Prof_ID, Prof_First_Name, Prof_Last_Name, Prof_Email, Dept_ID) VALUES (10, 'Imran', 'Hashmi', 'imran.h@nu.edu.pk', 10)
SELECT 1 FROM dual;

-- 7. Child Table: Course
INSERT ALL
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (1, 'Programming Fundamentals', 3, 1)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (2, 'Circuit Analysis', 3, 2)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (3, 'Thermodynamics', 3, 3)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (4, 'Structural Analysis', 3, 4)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (5, 'Principles of Management', 3, 5)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (6, 'Quantum Mechanics', 3, 6)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (7, 'Calculus I', 3, 7)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (8, 'Modern Poetry', 3, 8)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (9, 'Islamic History', 3, 9)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (10, 'Software Design', 3, 10)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (11, 'Programming Lab', 1, 1)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (12, 'Circuits Lab', 1, 2)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (13, 'Workshop Practice', 1, 3)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (14, 'Surveying Lab', 1, 4)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (15, 'Business Comm Lab', 1, 5)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (16, 'Physics Lab', 1, 6)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (17, 'MATLAB for Math', 1, 7)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (18, 'Language Lab', 1, 8)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (19, 'Arabic Recitation', 1, 9)
    INTO Course (Course_ID, Course_Name, Credits, Dept_ID) VALUES (20, 'SQA Lab', 1, 10)
SELECT 1 FROM dual;

-- 8. Child Table: Student
INSERT ALL
    INTO Student (Student_ID, First_Name, Last_Name, Street, Zip_Code, Email, Dept_ID) VALUES (1, 'Ali', 'Raza', 'M.A Jinnah Road', 74200, 'ali.r@std.edu.pk', 1)
    INTO Student (Student_ID, First_Name, Last_Name, Street, Zip_Code, Email, Dept_ID) VALUES (2, 'Usman', 'Sheikh', 'Mall Road', 54000, 'usman.s@std.edu.pk', 2)
    INTO Student (Student_ID, First_Name, Last_Name, Street, Zip_Code, Email, Dept_ID) VALUES (3, 'Zainab', 'Abbas', 'F-8 Markaz', 44000, 'zainab.a@std.edu.pk', 3)
    INTO Student (Student_ID, First_Name, Last_Name, Street, Zip_Code, Email, Dept_ID) VALUES (4, 'Fatima', 'Jinnah', 'DHA Phase 5', 54000, 'fatima.j@std.edu.pk', 4)
    INTO Student (Student_ID, First_Name, Last_Name, Street, Zip_Code, Email, Dept_ID) VALUES (5, 'Haris', 'Rauf', 'Bahria Town', 46000, 'haris.r@std.edu.pk', 5)
    INTO Student (Student_ID, First_Name, Last_Name, Street, Zip_Code, Email, Dept_ID) VALUES (6, 'Shaheen', 'Afridi', 'Gulberg', 54000, 'shaheen.a@std.edu.pk', 6)
    INTO Student (Student_ID, First_Name, Last_Name, Street, Zip_Code, Email, Dept_ID) VALUES (7, 'Babar', 'Azam', 'Clifton', 74200, 'babar.a@std.edu.pk', 7)
    INTO Student (Student_ID, First_Name, Last_Name, Street, Zip_Code, Email, Dept_ID) VALUES (8, 'Mohammad', 'Rizwan', 'Tariq Road', 74200, 'mohammad.r@std.edu.pk', 8)
    INTO Student (Student_ID, First_Name, Last_Name, Street, Zip_Code, Email, Dept_ID) VALUES (9, 'Shadab', 'Khan', 'Saddar', 46000, 'shadab.k@std.edu.pk', 9)
    INTO Student (Student_ID, First_Name, Last_Name, Street, Zip_Code, Email, Dept_ID) VALUES (10, 'Asif', 'Ali', 'University Road', 25000, 'asif.a@std.edu.pk', 10)
SELECT 1 FROM dual;

-- 9. Child Table: Professor_Phone (2 per prof)
INSERT ALL
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (1, '0300-1111111')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (1, '051-1111111')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (2, '0300-2222222')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (2, '051-2222222')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (3, '0300-3333333')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (3, '051-3333333')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (4, '0300-4444444')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (4, '051-4444444')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (5, '0300-5555555')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (5, '051-5555555')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (6, '0300-6666666')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (6, '051-6666666')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (7, '0300-7777777')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (7, '051-7777777')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (8, '0300-8888888')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (8, '051-8888888')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (9, '0300-9999999')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (9, '051-9999999')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (10, '0300-0000000')
    INTO Professor_Phone (Prof_ID, Prof_Phone) VALUES (10, '051-0000000')
SELECT 1 FROM dual;

-- 10. Child Table: Student_Phone (2 per student)
INSERT ALL
    INTO Student_Phone (Student_ID, Phone) VALUES (1, '0321-1111111')
    INTO Student_Phone (Student_ID, Phone) VALUES (1, '021-1111111')
    INTO Student_Phone (Student_ID, Phone) VALUES (2, '0321-2252222')
    INTO Student_Phone (Student_ID, Phone) VALUES (2, '021-2221222')
    INTO Student_Phone (Student_ID, Phone) VALUES (3, '0321-3343333')
    INTO Student_Phone (Student_ID, Phone) VALUES (3, '021-3338333')
    INTO Student_Phone (Student_ID, Phone) VALUES (4, '0321-4414444')
    INTO Student_Phone (Student_ID, Phone) VALUES (4, '021-4444444')
    INTO Student_Phone (Student_ID, Phone) VALUES (5, '0321-5595555')
    INTO Student_Phone (Student_ID, Phone) VALUES (5, '021-5550555')
    INTO Student_Phone (Student_ID, Phone) VALUES (6, '0321-6676666')
    INTO Student_Phone (Student_ID, Phone) VALUES (6, '021-6663666')
    INTO Student_Phone (Student_ID, Phone) VALUES (7, '0321-7717777')
    INTO Student_Phone (Student_ID, Phone) VALUES (7, '021-7703777')
    INTO Student_Phone (Student_ID, Phone) VALUES (8, '0321-8838888')
    INTO Student_Phone (Student_ID, Phone) VALUES (8, '021-8888488')
    INTO Student_Phone (Student_ID, Phone) VALUES (9, '0321-9599999')
    INTO Student_Phone (Student_ID, Phone) VALUES (9, '021-9109999')
    INTO Student_Phone (Student_ID, Phone) VALUES (10, '0321-9900000')
    INTO Student_Phone (Student_ID, Phone) VALUES (10, '021-0008800')
SELECT 1 FROM dual;

-- 11. Child Table: TheoryCourse
INSERT ALL
    INTO TheoryCourse (Course_ID, Textbook) VALUES (1, 'C++ How to Program')
    INTO TheoryCourse (Course_ID, Textbook) VALUES (2, 'Engineering Circuit Analysis')
    INTO TheoryCourse (Course_ID, Textbook) VALUES (3, 'Fundamentals of Thermodynamics')
    INTO TheoryCourse (Course_ID, Textbook) VALUES (4, 'Structural Analysis by Hibbeler')
    INTO TheoryCourse (Course_ID, Textbook) VALUES (5, 'Management by Robbins')
    INTO TheoryCourse (Course_ID, Textbook) VALUES (6, 'Intro to Quantum Mechanics')
    INTO TheoryCourse (Course_ID, Textbook) VALUES (7, 'Calculus by Thomas')
    INTO TheoryCourse (Course_ID, Textbook) VALUES (8, 'The Waste Land')
    INTO TheoryCourse (Course_ID, Textbook) VALUES (9, 'History of Islam')
    INTO TheoryCourse (Course_ID, Textbook) VALUES (10, 'Software Engineering by Sommerville')
SELECT 1 FROM dual;

-- 12. Child Table: LabCourse
INSERT ALL
    INTO LabCourse (Course_ID, Software) VALUES (11, 'Dev-C++')
    INTO LabCourse (Course_ID, Software) VALUES (12, 'Multisim')
    INTO LabCourse (Course_ID, Software) VALUES (13, 'AutoCAD')
    INTO LabCourse (Course_ID, Software) VALUES (14, 'Civil 3D')
    INTO LabCourse (Course_ID, Software) VALUES (15, 'MS Office')
    INTO LabCourse (Course_ID, Software) VALUES (16, 'LabVIEW')
    INTO LabCourse (Course_ID, Software) VALUES (17, 'MATLAB')
    INTO LabCourse (Course_ID, Software) VALUES (18, 'Rosetta Stone')
    INTO LabCourse (Course_ID, Software) VALUES (19, 'Tajweed App')
    INTO LabCourse (Course_ID, Software) VALUES (20, 'Selenium')
SELECT 1 FROM dual;

-- 13. Child Table: Assignment
INSERT ALL
    INTO Assignment (Assignment_ID, Title, Description, Due_Date, Course_ID) VALUES ('A1', 'Loops Assignment', 'Write a program using loops', TO_DATE('2024-10-15', 'YYYY-MM-DD'), 1)
    INTO Assignment (Assignment_ID, Title, Description, Due_Date, Course_ID) VALUES ('A2', 'Circuit Design', 'Solve nodal analysis', TO_DATE('2024-10-16', 'YYYY-MM-DD'), 2)
    INTO Assignment (Assignment_ID, Title, Description, Due_Date, Course_ID) VALUES ('A3', 'Heat Transfer', 'Calculate heat flow', TO_DATE('2024-10-17', 'YYYY-MM-DD'), 3)
    INTO Assignment (Assignment_ID, Title, Description, Due_Date, Course_ID) VALUES ('A4', 'Beam Deflection', 'Analyze simply supported beam', TO_DATE('2024-10-18', 'YYYY-MM-DD'), 4)
    INTO Assignment (Assignment_ID, Title, Description, Due_Date, Course_ID) VALUES ('A5', 'SWOT Analysis', 'Case study on a local business', TO_DATE('2024-10-19', 'YYYY-MM-DD'), 5)
    INTO Assignment (Assignment_ID, Title, Description, Due_Date, Course_ID) VALUES ('A6', 'Schrodinger Eq', 'Solve for infinite square well', TO_DATE('2024-10-20', 'YYYY-MM-DD'), 6)
    INTO Assignment (Assignment_ID, Title, Description, Due_Date, Course_ID) VALUES ('A7', 'Derivatives', 'Find critical points', TO_DATE('2024-10-21', 'YYYY-MM-DD'), 7)
    INTO Assignment (Assignment_ID, Title, Description, Due_Date, Course_ID) VALUES ('A8', 'Poetry Critique', 'Analyze Eliot imagery', TO_DATE('2024-10-22', 'YYYY-MM-DD'), 8)
    INTO Assignment (Assignment_ID, Title, Description, Due_Date, Course_ID) VALUES ('A9', 'Khilafat Period', 'Essay on early conquests', TO_DATE('2024-10-23', 'YYYY-MM-DD'), 9)
    INTO Assignment (Assignment_ID, Title, Description, Due_Date, Course_ID) VALUES ('A10', 'UML Diagram', 'Draw use case diagram', TO_DATE('2024-10-24', 'YYYY-MM-DD'), 10)
SELECT 1 FROM dual;

-- 14. Child Table: Exam
INSERT ALL
    INTO Exam (Exam_ID, "DATE", Type, Classroom_ID, Course_ID) VALUES ('EX1', TO_DATE('2024-11-01', 'YYYY-MM-DD'), 'Midterm', 1, 1)
    INTO Exam (Exam_ID, "DATE", Type, Classroom_ID, Course_ID) VALUES ('EX2', TO_DATE('2024-11-02', 'YYYY-MM-DD'), 'Midterm', 2, 2)
    INTO Exam (Exam_ID, "DATE", Type, Classroom_ID, Course_ID) VALUES ('EX3', TO_DATE('2024-11-03', 'YYYY-MM-DD'), 'Midterm', 3, 3)
    INTO Exam (Exam_ID, "DATE", Type, Classroom_ID, Course_ID) VALUES ('EX4', TO_DATE('2024-11-04', 'YYYY-MM-DD'), 'Midterm', 4, 4)
    INTO Exam (Exam_ID, "DATE", Type, Classroom_ID, Course_ID) VALUES ('EX5', TO_DATE('2024-11-05', 'YYYY-MM-DD'), 'Midterm', 5, 5)
    INTO Exam (Exam_ID, "DATE", Type, Classroom_ID, Course_ID) VALUES ('EX6', TO_DATE('2024-11-06', 'YYYY-MM-DD'), 'Midterm', 6, 6)
    INTO Exam (Exam_ID, "DATE", Type, Classroom_ID, Course_ID) VALUES ('EX7', TO_DATE('2024-11-07', 'YYYY-MM-DD'), 'Midterm', 7, 7)
    INTO Exam (Exam_ID, "DATE", Type, Classroom_ID, Course_ID) VALUES ('EX8', TO_DATE('2024-11-08', 'YYYY-MM-DD'), 'Midterm', 8, 8)
    INTO Exam (Exam_ID, "DATE", Type, Classroom_ID, Course_ID) VALUES ('EX9', TO_DATE('2024-11-09', 'YYYY-MM-DD'), 'Midterm', 9, 9)
    INTO Exam (Exam_ID, "DATE", Type, Classroom_ID, Course_ID) VALUES ('EX10', TO_DATE('2024-11-10', 'YYYY-MM-DD'), 'Midterm', 10, 10)
SELECT 1 FROM dual;

-- 15. Child Table: Teaches
INSERT ALL
    INTO Teaches (Prof_ID, Course_ID, Semester_ID) VALUES (1, 1, 5)
    INTO Teaches (Prof_ID, Course_ID, Semester_ID) VALUES (2, 2, 5)
    INTO Teaches (Prof_ID, Course_ID, Semester_ID) VALUES (3, 3, 5)
    INTO Teaches (Prof_ID, Course_ID, Semester_ID) VALUES (4, 4, 5)
    INTO Teaches (Prof_ID, Course_ID, Semester_ID) VALUES (5, 5, 5)
    INTO Teaches (Prof_ID, Course_ID, Semester_ID) VALUES (6, 6, 5)
    INTO Teaches (Prof_ID, Course_ID, Semester_ID) VALUES (7, 7, 5)
    INTO Teaches (Prof_ID, Course_ID, Semester_ID) VALUES (8, 8, 5)
    INTO Teaches (Prof_ID, Course_ID, Semester_ID) VALUES (9, 9, 5)
    INTO Teaches (Prof_ID, Course_ID, Semester_ID) VALUES (10, 10, 5)
SELECT 1 FROM dual;

-- 16. Child Table: Enrollment
INSERT ALL
    INTO Enrollment (Enroll_ID, Student_ID, Course_ID, Semester_ID, Enrollment_Date) VALUES (001, 1, 1, 5, TO_DATE('2024-08-15', 'YYYY-MM-DD'))
    INTO Enrollment (Enroll_ID, Student_ID, Course_ID, Semester_ID, Enrollment_Date) VALUES (002, 2, 2, 5, TO_DATE('2024-08-16', 'YYYY-MM-DD'))
    INTO Enrollment (Enroll_ID, Student_ID, Course_ID, Semester_ID, Enrollment_Date) VALUES (003, 3, 3, 5, TO_DATE('2024-08-17', 'YYYY-MM-DD'))
    INTO Enrollment (Enroll_ID, Student_ID, Course_ID, Semester_ID, Enrollment_Date) VALUES (004, 4, 4, 5, TO_DATE('2024-08-18', 'YYYY-MM-DD'))
    INTO Enrollment (Enroll_ID, Student_ID, Course_ID, Semester_ID, Enrollment_Date) VALUES (005, 5, 5, 5, TO_DATE('2024-08-19', 'YYYY-MM-DD'))
    INTO Enrollment (Enroll_ID, Student_ID, Course_ID, Semester_ID, Enrollment_Date) VALUES (006, 6, 6, 5, TO_DATE('2024-08-20', 'YYYY-MM-DD'))
    INTO Enrollment (Enroll_ID, Student_ID, Course_ID, Semester_ID, Enrollment_Date) VALUES (007, 7, 7, 5, TO_DATE('2024-08-21', 'YYYY-MM-DD'))
    INTO Enrollment (Enroll_ID, Student_ID, Course_ID, Semester_ID, Enrollment_Date) VALUES (008, 8, 8, 5, TO_DATE('2024-08-22', 'YYYY-MM-DD'))
    INTO Enrollment (Enroll_ID, Student_ID, Course_ID, Semester_ID, Enrollment_Date) VALUES (009, 9, 9, 5, TO_DATE('2024-08-23', 'YYYY-MM-DD'))
    INTO Enrollment (Enroll_ID, Student_ID, Course_ID, Semester_ID, Enrollment_Date) VALUES (0010, 10, 10, 5, TO_DATE('2024-08-24', 'YYYY-MM-DD'))
SELECT 1 FROM dual;

-- 17. Child Table: Grade
INSERT ALL
    INTO Grade (Enroll_ID, Percentage) VALUES (001, 90)
    INTO Grade (Enroll_ID, Percentage) VALUES (002, 85)
    INTO Grade (Enroll_ID, Percentage) VALUES (003, 80)
    INTO Grade (Enroll_ID, Percentage) VALUES (004, 75)
    INTO Grade (Enroll_ID, Percentage) VALUES (005, 70)
    INTO Grade (Enroll_ID, Percentage) VALUES (006, 65)
    INTO Grade (Enroll_ID, Percentage) VALUES (007, 60)
    INTO Grade (Enroll_ID, Percentage) VALUES (008, 55)
    INTO Grade (Enroll_ID, Percentage) VALUES (009, 50)
    INTO Grade (Enroll_ID, Percentage) VALUES (0010, 90)
SELECT 1 FROM dual;