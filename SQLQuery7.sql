--Branch
CREATE PROCEDURE InsertBranch
@BranchName NVARCHAR(100),
@Location NVARCHAR(200)
AS
BEGIN
INSERT INTO Branch (BranchName, Location)
VALUES (@BranchName, @Location)
END

CREATE PROCEDURE UpdateBranch
@BranchID INT,
@BranchName NVARCHAR(100),
@Location NVARCHAR(200)
AS
BEGIN
UPDATE Branch
SET BranchName = @BranchName,
    Location = @Location
WHERE BranchID = @BranchID
END

CREATE PROCEDURE DeleteBranch
@BranchID INT
AS
BEGIN
DELETE FROM Branch
WHERE BranchID = @BranchID
END

CREATE PROCEDURE SelectBranch
AS
BEGIN
SELECT *
FROM Branch
END

--track
CREATE PROCEDURE InsertTrack
@TrackName NVARCHAR(100),
@BranchID INT,
@DurationMonths INT
AS
BEGIN
INSERT INTO Track (TrackName, BranchID, DurationMonths)
VALUES (@TrackName, @BranchID, @DurationMonths)
END

CREATE PROCEDURE UpdateTrack
@TrackID INT,
@TrackName NVARCHAR(100),
@BranchID INT,
@DurationMonths INT
AS
BEGIN
UPDATE Track
SET TrackName=@TrackName,
    BranchID=@BranchID,
    DurationMonths=@DurationMonths
WHERE TrackID=@TrackID
END

CREATE PROCEDURE DeleteTrack
@TrackID INT
AS
BEGIN
DELETE FROM Track
WHERE TrackID=@TrackID
END

CREATE PROCEDURE SelectByBranch
@BranchID INT
AS
BEGIN
SELECT *
FROM Track
WHERE BranchID=@BranchID
END

--Course
CREATE PROCEDURE InsertCourse
@CourseName NVARCHAR(100),
@MinDegree INT,
@MaxDegree INT
AS
BEGIN
INSERT INTO Course (CourseName,MinDegree,MaxDegree)
VALUES (@CourseName,@MinDegree,@MaxDegree)
END

CREATE PROCEDURE UpdateCourse
@CourseID INT,
@CourseName NVARCHAR(100),
@MinDegree INT,
@MaxDegree INT
AS
BEGIN
UPDATE Course
SET CourseName=@CourseName,
    MinDegree=@MinDegree,
    MaxDegree=@MaxDegree
WHERE CourseID=@CourseID
END

CREATE PROCEDURE DeleteCourse
@CourseID INT
AS
BEGIN
DELETE FROM Course
WHERE CourseID=@CourseID
END 

CREATE PROCEDURE SelectByTrack
@TrackID INT
AS
BEGIN
SELECT *
FROM Track_Course
WHERE TrackID=@TrackID
END

--Instructor
CREATE PROCEDURE InsertInstructor
@InstructorName NVARCHAR(100),
@Email NVARCHAR(100),
@DepartmentNo INT
AS
BEGIN
INSERT INTO Instructor (InstructorName,Email,DepartmentNo)
VALUES (@InstructorName,@Email,@DepartmentNo)
END

CREATE PROCEDURE UpdateInstructor
@InstructorID INT,
@InstructorName NVARCHAR(100),
@Email NVARCHAR(100),
@DepartmentNo INT
AS
BEGIN
UPDATE Instructor
SET InstructorName=@InstructorName,
    Email=@Email,
    DepartmentNo=@DepartmentNo
WHERE InstructorID=@InstructorID
END

CREATE PROCEDURE AssignInstructorToCourse
@InstructorID INT,
@CourseID INT
AS
BEGIN
INSERT INTO Instructor_Course (InstructorID,CourseID)
VALUES (@InstructorID,@CourseID)
END

--Student
CREATE PROCEDURE InsertStudent
@StudentName NVARCHAR(100),
@Email NVARCHAR(100),
@Phone NVARCHAR(20)
AS
BEGIN
INSERT INTO Student (StudentName,Email,Phone)
VALUES (@StudentName,@Email,@Phone)
END

CREATE PROCEDURE UpdateStudent
@StudentID INT,
@StudentName NVARCHAR(100),
@Email NVARCHAR(100),
@Phone NVARCHAR(20)
AS
BEGIN
UPDATE Student
SET StudentName=@StudentName,
    Email=@Email,
    Phone=@Phone
WHERE StudentID=@StudentID
END

CREATE PROCEDURE DeleteStudent
@StudentID INT
AS
BEGIN
DELETE FROM Student
WHERE StudentID=@StudentID
END

CREATE PROCEDURE AssignStudentToTrack
@StudentID INT,
@TrackID INT
AS
BEGIN
INSERT INTO Student_Track (StudentID,TrackID)
VALUES (@StudentID,@TrackID)
END

--question

CREATE PROCEDURE InsertQuestion
@CourseID INT,
@QuestionText NVARCHAR(MAX),
@QuestionType NVARCHAR(10),
@Points INT
AS
BEGIN
INSERT INTO Question (CourseID,QuestionText,QuestionType,Points)
VALUES (@CourseID,@QuestionText,@QuestionType,@Points)
END

CREATE PROCEDURE UpdateQuestion
@QuestionID INT,
@QuestionText NVARCHAR(MAX),
@Points INT
AS
BEGIN
UPDATE Question
SET QuestionText=@QuestionText,
    Points=@Points
WHERE QuestionID=@QuestionID
END

CREATE PROCEDURE DeleteQuestion
@QuestionID INT
AS
BEGIN
DELETE FROM Question
WHERE QuestionID=@QuestionID
END

--Option
CREATE PROCEDURE InsertOption
@QuestionID INT,
@OptionText NVARCHAR(MAX),
@OptionOrder INT
AS
BEGIN
INSERT INTO [Option] (QuestionID,OptionText,OptionOrder)
VALUES (@QuestionID,@OptionText,@OptionOrder)
END

--ModelAnswer
CREATE PROCEDURE SetModelAnswer
@QuestionID INT,
@OptionID INT
AS
BEGIN
INSERT INTO ModelAnswer (QuestionID,OptionID)
VALUES (@QuestionID,@OptionID)
END
