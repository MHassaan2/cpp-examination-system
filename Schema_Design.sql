BEGIN
   FOR cur_rec IN (
      SELECT table_name 
      FROM user_tables 
      WHERE table_name IN (
         'GRADE', 'ENROLLMENT', 'TEACHES', 'EXAM', 'ASSIGNMENT',
         'LABCOURSE', 'THEORYCOURSE', 'STUDENT_PHONE', 'PROFESSOR_PHONE',
         'STUDENT', 'COURSE', 'PROFESSOR', 'GRADING_SCALE',
         'CLASSROOM', 'SEMESTER', 'DEPARTMENT', 'ZIP_LOCATION'
      )
   ) LOOP
      EXECUTE IMMEDIATE 'DROP TABLE ' || cur_rec.table_name || ' CASCADE CONSTRAINTS';
   END LOOP;
END;
/

CREATE TABLE Zip_Location (
    Zip_Code VARCHAR2(20),
    City VARCHAR2(100) NOT NULL,
    State VARCHAR2(100) NOT NULL,
    CONSTRAINT pk_zip_location PRIMARY KEY (Zip_Code)
);

CREATE TABLE Department (
    Dept_ID NUMBER,
    Dept_Name VARCHAR2(100) NOT NULL,
    Dept_Location VARCHAR2(200),
    CONSTRAINT pk_department PRIMARY KEY (Dept_ID),
    CONSTRAINT uq_dept_name UNIQUE (Dept_Name)
);

CREATE TABLE Semester (
    Semester_ID NUMBER,
    Name VARCHAR2(50) NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE NOT NULL,
    Semester_Year NUMBER(4) NOT NULL,
    CONSTRAINT pk_semester PRIMARY KEY (Semester_ID),
    CONSTRAINT chk_semester_dates CHECK (Start_Date < End_Date)
);

CREATE TABLE Classroom (
    Room_ID NUMBER,
    Building VARCHAR2(100) NOT NULL,
    Capacity NUMBER(3),
    CONSTRAINT pk_classroom PRIMARY KEY (Room_ID),
    CONSTRAINT chk_capacity CHECK (Capacity > 0)
);

CREATE TABLE Grading_Scale (
    Percentage NUMBER(5,2),
    Letter_Grade VARCHAR2(2) NOT NULL,
    CONSTRAINT pk_grading_scale PRIMARY KEY (Percentage),
    CONSTRAINT chk_percentage CHECK (Percentage >= 0 AND Percentage <= 100)
);

CREATE TABLE Professor (
    Prof_ID NUMBER,
    Prof_First_Name VARCHAR2(50) NOT NULL,
    Prof_Last_Name VARCHAR2(50) NOT NULL,
    Prof_Email VARCHAR2(100),
    Dept_ID NUMBER,
    CONSTRAINT pk_professor PRIMARY KEY (Prof_ID),
    CONSTRAINT uq_prof_email UNIQUE (Prof_Email),
    CONSTRAINT fk_prof_dept FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID) ON DELETE SET NULL
);

CREATE TABLE Course (
    Course_ID NUMBER,
    Course_Name VARCHAR2(150) NOT NULL,
    Credits NUMBER(3),
    Dept_ID NUMBER,
    CONSTRAINT pk_course PRIMARY KEY (Course_ID),
    CONSTRAINT chk_credits CHECK (Credits >= 0),
    CONSTRAINT fk_course_dept FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID) ON DELETE CASCADE
);

CREATE TABLE Student (
    Student_ID NUMBER,
    First_Name VARCHAR2(50) NOT NULL,
    Last_Name VARCHAR2(50) NOT NULL,
    Street VARCHAR2(200),
    Zip_Code VARCHAR2(20),
    Email VARCHAR2(100),
    Dept_ID NUMBER,
    CONSTRAINT pk_student PRIMARY KEY (Student_ID),
    CONSTRAINT uq_student_email UNIQUE (Email),
    CONSTRAINT fk_student_zip FOREIGN KEY (Zip_Code) REFERENCES Zip_Location(Zip_Code) ON DELETE SET NULL,
    CONSTRAINT fk_student_dept FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID) ON DELETE SET NULL
);

CREATE TABLE Professor_Phone (
    Prof_ID NUMBER,
    Prof_Phone VARCHAR2(20),
    CONSTRAINT pk_prof_phone PRIMARY KEY (Prof_ID, Prof_Phone),
    CONSTRAINT fk_profphone_prof FOREIGN KEY (Prof_ID) REFERENCES Professor(Prof_ID) ON DELETE CASCADE
);

CREATE TABLE Student_Phone (
    Student_ID NUMBER,
    Phone VARCHAR2(20),
    CONSTRAINT pk_student_phone PRIMARY KEY (Student_ID, Phone),
    CONSTRAINT fk_studphone_stud FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID) ON DELETE CASCADE
);

CREATE TABLE TheoryCourse (
    Course_ID NUMBER,
    Textbook VARCHAR2(200),
    CONSTRAINT pk_theorycourse PRIMARY KEY (Course_ID),
    CONSTRAINT fk_theory_course FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID) ON DELETE CASCADE
);

CREATE TABLE LabCourse (
    Course_ID NUMBER,
    Software VARCHAR2(200),
    CONSTRAINT pk_labcourse PRIMARY KEY (Course_ID),
    CONSTRAINT fk_lab_course FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID) ON DELETE CASCADE
);

CREATE TABLE Assignment (
    Assignment_ID NUMBER,
    Title VARCHAR2(150) NOT NULL,
    Description VARCHAR2(1000),
    Due_Date DATE,
    Course_ID NUMBER,
    CONSTRAINT pk_assignment PRIMARY KEY (Assignment_ID),
    CONSTRAINT fk_assign_course FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID) ON DELETE CASCADE
);

CREATE TABLE Exam (
    Exam_ID VARCHAR2(20),
    "DATE" DATE, 
    Type VARCHAR2(50),
    Classroom_ID NUMBER,
    Course_ID NUMBER,
    CONSTRAINT pk_exam PRIMARY KEY (Exam_ID),
    CONSTRAINT chk_exam_type CHECK (Type IN ('Midterm', 'Final', 'Quiz')),
    CONSTRAINT fk_exam_classroom FOREIGN KEY (Classroom_ID) REFERENCES Classroom(Room_ID) ON DELETE SET NULL,
    CONSTRAINT fk_exam_course FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID) ON DELETE CASCADE
);

CREATE TABLE Teaches (
    Prof_ID NUMBER,
    Course_ID NUMBER,
    Semester_ID NUMBER,
    CONSTRAINT pk_teaches PRIMARY KEY (Prof_ID, Course_ID, Semester_ID),
    CONSTRAINT fk_teaches_prof FOREIGN KEY (Prof_ID) REFERENCES Professor(Prof_ID) ON DELETE CASCADE,
    CONSTRAINT fk_teaches_course FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID) ON DELETE CASCADE,
    CONSTRAINT fk_teaches_sem FOREIGN KEY (Semester_ID) REFERENCES Semester(Semester_ID) ON DELETE CASCADE
);

CREATE TABLE Enrollment (
    Enroll_ID NUMBER,
    Student_ID NUMBER NOT NULL,
    Course_ID NUMBER NOT NULL,
    Semester_ID NUMBER NOT NULL,
    Enrollment_Date DATE DEFAULT SYSDATE,
    CONSTRAINT pk_enrollment PRIMARY KEY (Enroll_ID),
    CONSTRAINT uq_enrollment UNIQUE (Student_ID, Course_ID, Semester_ID),
    CONSTRAINT fk_enroll_student FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID) ON DELETE CASCADE,
    CONSTRAINT fk_enroll_course FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID) ON DELETE CASCADE,
    CONSTRAINT fk_enroll_sem FOREIGN KEY (Semester_ID) REFERENCES Semester(Semester_ID) ON DELETE CASCADE
);

CREATE TABLE Grade (
    Enroll_ID NUMBER,
    Percentage NUMBER(5,2),
    CONSTRAINT pk_grade PRIMARY KEY (Enroll_ID),
    CONSTRAINT fk_grade_enroll FOREIGN KEY (Enroll_ID) REFERENCES Enrollment(Enroll_ID) ON DELETE CASCADE,
    CONSTRAINT fk_grade_scale FOREIGN KEY (Percentage) REFERENCES Grading_Scale(Percentage) ON DELETE SET NULL
);

