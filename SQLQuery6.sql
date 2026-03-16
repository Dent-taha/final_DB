CREATE ROLE Instructor;
GRANT SELECT, INSERT, UPDATE, DELETE ON Exam TO Instructor;

GRANT SELECT, INSERT, UPDATE, DELETE ON Question TO Instructor;

GRANT SELECT ON Course TO Instructor;

GRANT SELECT ON StudentExam TO Instructor;
DENY SELECT ON ModelAnswer TO Student;
--
CREATE ROLE Student;
GRANT SELECT ON Course TO Student;

GRANT SELECT ON Exam TO Student;

GRANT SELECT ON StudentExam TO Student;
--
CREATE ROLE Administrator;

ALTER ROLE db_owner
ADD MEMBER Administrator;
--
DENY SELECT ON Student TO Student
--

CREATE LOGIN StudentLogin
WITH PASSWORD = 'Student@123';


use final_project
create user  studentuser
for login StudentLogin;
alter role student
add member studentuser;

create login instructorlogin
with password ='instructor@123'

create user instructoruser 
for login  instructorlogin;

alter role  instructor
add member instructoruser;


--
create  login adminlogin
with password='admin@123'

create user adminuser
for login  adminlogin

alter role administrator  
add  member adminuser
