create procedure  CorrectExam
@StudentExamID int
as
begin 
begin transaction;

if @StudentExamID is  null
begin  
select 'ERRor'
rollback transaction  
return  ;
end
    DECLARE @Total int;

    select @Total = SUM(
        CASE 
            WHEN SA.ChosenOptionID = MA.OptionID 
            THEN Q.Points
            ELSE 0
        end
    )
    from StudentAnswer SA
    JOIN Question Q
        ON SA.QuestionID = Q.QuestionID
    JOIN ModelAnswer MA
        ON SA.QuestionID = MA.QuestionID
    where SA.StudentExamID = @StudentExamID;

    UPDATE StudentExam
    set TotalGrade = ISNULL(@Total,0)
    where StudentExamID = @StudentExamID;

    COMMIT;
end