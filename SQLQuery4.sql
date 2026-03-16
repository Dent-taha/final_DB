

create procedure GenerateExam
@CourseID int ,@ExamName nvarchar(200),@NumMCQ int,@NumTF int

as
begin
begin try

begin transaction

DECLARE @AvailableMCQ INT, @AvailableTF INT
DECLARE @ExamID INT

set @AvailableMCQ = (
select count(QuestionID)
from Question
where Question_Type='MCQ' and CourseID=@CourseID
)

set @AvailableTF = (
select count(QuestionID)
from Question
where Question_Type='TF' and CourseID=@CourseID
)

if @AvailableMCQ < @NumMCQ or @AvailableTF < @NumTF
begin
THROW 50001, 'Not enough questions available', 1
end

-- insert exam
insert into Exam(ExamName,CourseID,CreateDate,TotalQuestions)
values(@ExamName,@CourseID,getdate(),(@NumMCQ+@NumTF))

-- get exam id
set @ExamID = SCOPE_IDENTITY()

-- insert MCQ questions
insert into ExamQuestion(ExamID,QuestionID,OrderNO)
select top(@NumMCQ)
@ExamID,
QuestionID,
ROW_NUMBER() over(order by newid())
from Question
where CourseID=@CourseID
and Question_Type='MCQ'
order by NEWID()

-- insert TF questions
insert into ExamQuestion(ExamID,QuestionID,OrderNO)
select top(@NumTF)
@ExamID,
QuestionID,
ROW_NUMBER() over(order by newid()) + @NumMCQ
from Question
where CourseID=@CourseID
and Question_Type='TF'
order by NEWID()

commit transaction
end try

begin catch

rollback transaction

select
ERROR_NUMBER() as ErrorNumber,
ERROR_MESSAGE() as ErrorMessage

end catch
end