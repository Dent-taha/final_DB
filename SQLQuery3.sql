



create procedure  SubmitExamAnswers
@StudentId int,@ExamId  int,@StartTime datetime,@EndTime datetime,@Answers xml

as
begin
begin transaction
if @StudentId is  null
or
@ExamId is  null
or
@StartTime is null 
or
@EndTime is  null  
or
@Answers is null
begin  
select 'error'
rollback transaction
return;
end


declare @studentExamID int;
set @studentExamID=SCOPE_IDENTITY();
insert into StudentExam(StudentExamId,StudentID,ExamID,StartDate,EndDate)
values(@studentExamID,@StudentId,@ExamId,@StartTime,@EndTime)
--  insert steudent answer table
declare @StudedentAnswerId int;
set @StudedentAnswerId=SCOPE_IDENTITY();
insert into StudentAnswer(StudentAnswerID,StudentExamID,QuestionID,ChosenOptionID)
SELECT
@StudedentAnswerId,
@StudentExamID,
X.value('(QuestionID)[1]', 'INT'),
X.value('(ChosenOptionID)[1]', 'INT')

FROM @Answers.nodes('/Answers/Answer') AS A(X)

commit transaction 
end