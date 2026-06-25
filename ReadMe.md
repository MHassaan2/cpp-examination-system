# University Management System - Oracle SQL Database Project

##  Project Overview

This project is a complete implementation of a **relational database** for a University Management System built using **Oracle SQL**. The database is designed to efficiently manage all core university operations including student enrollment, course offering, faculty assignment, grade management, and academic record keeping.

The schema is normalized to **Third Normal Form (3NF)** to eliminate redundancy and ensure data integrity. The project includes **17 interconnected tables**, **20+ relationships**, and implements **10 complex business queries** that demonstrate real-world database usage.

---

##  Project Objectives

- Transform conceptual and logical database designs into a fully functional relational database
- Write optimized SQL scripts for schema creation, data population, and querying
- Implement advanced database objects (Views, Triggers) for automation
- Demonstrate practical business intelligence through complex SQL queries
- Produce professional technical documentation with execution outputs

---

##  Database Schema Design

### Core Entities (17 Tables)

| **Core Entities** | **Academic Structure** | **Operational Tables** |
|-------------------|----------------------|------------------------|
| Department | Course | Assignment |
| Professor | TheoryCourse | Exam |
| Professor_Phone | LabCourse | Teaches |
| Student | Semester | Enrollment |
| Student_Phone | Classroom | Grade |
| Zip_Location | | Grading_Scale |

### 3NF Relational Schema Highlights

- **Normalization**: All transitive dependencies removed (e.g., Zip_Location table split from Student, Grading_Scale table split from Grade)
- **Integrity Constraints**: Primary keys, foreign keys with ON DELETE CASCADE/SET NULL, UNIQUE, NOT NULL, CHECK constraints
- **Referential Integrity**: Proper parent-child relationships maintained with correct insertion order

---

##  Key SQL Features Implemented

### 10 Business Queries

| Query Type | Count | Description |
|------------|-------|-------------|
| INNER JOIN | 5+ | Combine data from multiple tables (Student+Enrollment+Course) |
| LEFT JOIN | 2 | Find professors not teaching, Theory vs Lab courses |
| Aggregation + GROUP BY | 3 | COUNT, AVG, SUM with HAVING clause |
| Subqueries | 2 | Nested subquery with IN, Correlated subquery with EXISTS |
| Advanced Objects | 2 | VIEW (StudentGradeView), TRIGGER (Grade percentage validation) |

### Sample Business Questions Answered

1. Which students are enrolled in which courses and when?
2. Which professors are currently not assigned to any course?
3. Which courses have more than 1 student enrolled?
4. Which departments have average credits > 2?
5. Students enrolled in a specific professor's courses
6. Courses that have at least one assignment
7. Department with the highest total enrolled credits

---

##  Technology Stack

| Component | Technology |
|-----------|------------|
| RDBMS | Oracle Database 10g XE |
| Language | SQL (DDL, DML, DQL) |
| Advanced Objects | Views, Triggers |
| Documentation | PDF Report with screenshots |
| Version Control | GitHub |

---

##  Project Structure

```
University-Management-System-SQL/
├── Schema_Design.sql # DDL script - Creates 17 tables with constraints
├── Data_Population.sql # DML script - Inserts 10-15 records per table
├── Business_Queries.sql # 10 business queries with comments
├── Final_Report.pdf # Complete technical documentation (15-20 pages)
└── README.md # Project overview and instructions
```

---

##  How to Run the Project

### Prerequisites
- Oracle Database 10g XE or higher
- Oracle SQL Developer or SQL*Plus

### Step-by-Step Execution

1. **Login to Oracle** (SQL Developer / SQL*Plus)
2. **Run DDL Script**: `@Schema_Design.sql` → Creates all 17 tables with constraints
3. **Run DML Script**: `@Data_Population.sql` → Inserts 10-15 sample records per table
4. **Run Business Queries**: `@Business_Queries.sql` → Executes all 10 queries
5. **Verify Results**: Check outputs for each query

---

