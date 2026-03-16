alter procedure  
Report_StudentsByDepartment
@Departmentno int
as

begin
begin transaction
if @Departmentno is null
begin
select 'you must enter valid Dapartment  nummber'
rollback transaction
return;
end
select s.StudentId,StudentName,s.Email,phone,TrackName,BranchName
from Student s,Student_Track st,Branch b,instructor i,instructor_Course ic,Course c,Track_course tc,
Track t
where
i.Departmentno=@Departmentno
and
i.instructorID=ic.instructorID
and
ic.CourseID=c.CourseID
and
c.CourseID=tc.CourseID
and
tc.TrackId=t.TrackID
and
t.TrackID=st.TrackId and t.BranchID=b.BranchID 
and
st.StudentID=s.StudentID
commit transaction

end
----

create procedure
Report_StudentGrades
@StudentId int
as
begin
begin transaction
if @StudentId is  null
begin
select'you must  enter valid student  id  '
rollback transaction 
return;
end

select CourseName,ExamName,TotalGrade,MaxDegree,((TotalGrade/MaxDegree)*100) as 'percentage'
from 
Course c,Exam e,StudentExam ste	,Student s
where
s.StudentID=@StudentId
and
s.StudentID=ste.StudentID
and
ste.ExamID=e.ExamID
and
e.CourseID=c.CourseID
commit transaction 

end
--
CREATE procedure  
	Report_InstructorCourses
@instructorID int
as
begin
begin transaction 
if @instructorID is  null
begin 
select 'you must  type valid instructor id'
rollback transaction 
return;
end
select CourseName,TrackName,count(s.StudentID) as 'Student Count'
from
Course c,Track t,Track_course tc,instructor i,instructor_Course ic,Student s,Student_Track st
where
i.instructorID=@instructorID
and
i.instructorID=ic.instructorID
and
ic.CourseID=tc.CourseID
and
tc.TrackId=t.TrackID
and
t.TrackID=st.TrackId
and
st.StudentID=s.StudentID
group by   c.CourseName,
        t.TrackName
commit transaction 
end