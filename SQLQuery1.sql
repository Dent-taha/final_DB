

create table  Branch(BranchID int primary key ,BranchName nvarchar(100),location varchar(200) );

create table Track(TrackID int primary key,TrackName nvarchar(100),BranchID  int ,DurationMonths int
, constraint BT_fk foreign key (BranchID) references Branch(BranchID )ON DELETE NO ACTION
);

create table Course(CourseID int primary key,CourseName nvarchar(100),MinDegree  int ,MaxDegree int);
create table Track_course(TrackId int,CourseID int,constraint tc1_fk foreign key (TrackId) references Track(TrackID)
ON DELETE NO ACTION,constraint tc2_fk foreign key (CourseID) references Course(CourseID) ON DELETE NO ACTION,constraint tc_pk primary 
key(CourseID,TrackId)
);
-- 
create table instructor (instructorID int  primary key,
instructorName nvarchar(100),
Email nvarchar(200) unique ,
Departmentno int);

create table instructor_Course(instructorID int,CourseID  int,
constraint IC1_fk foreign key (instructorID) references instructor(instructorID) ON DELETE NO ACTION,
constraint IC2_fk foreign key (CourseID) references Course (CourseID) ON DELETE NO ACTION,
constraint IC_pk primary key (instructorID,CourseId)
);

create table  Student(
StudentID int  primary key,
StudentName nvarchar(100),
Email nvarchar(200) unique ,
phone nvarchar(20)
);

create table Student_Track(
StudentID int,
TrackId int,
constraint ST1_FK foreign key (StudentID) references Student(StudentID)ON DELETE NO ACTION,
constraint ST2_FK foreign key (TrackID) references Track(TrackID)ON DELETE NO ACTION,
constraint ST_PK primary key (StudentID,TrackID)
);


create table Question
(
QuestionId int primary key identity (1,1),
CourseID int,
constraint CQ_FK foreign key (CourseId) references Course(CourseId)ON DELETE NO ACTION,
Question_Text nvarchar(max),
Question_Type nvarchar(20),
constraint Q_chin check (Question_Type  in ('MCQ','TF'))
);

--

create table  [Option] 
(
OptionID int  primary key identity(1,1) ,
QuestionId int, 
OptionText nvarchar(max),
OptionOrder int,
constraint OQ_FK foreign key (QuestionID) references Question(QuestionID)ON DELETE NO ACTION
);


create table 
ModelAnswer(
ModelAnswerID int primary key identity (1,1),
QuestionID int unique ,
constraint QMA_FK foreign key (QuestionID) references Question(QuestionId)ON DELETE NO ACTION,
OptionID int,
constraint OMA_FK foreign key (OptionID) references [Option](OptionID)ON DELETE NO ACTION
);

create Table Exam(
ExamID int  primary key identity (1,1),
ExamName nvarchar(150),
CourseID int,
CreateDate datetime,
TotalQuestions int,
constraint CEX_FK foreign key  (CourseID) references Course(CourseID)ON DELETE NO ACTION
);
--
create table ExamQuestion
(
ExamID int ,constraint EXQ1_FK  foreign key (ExamID) references Exam(ExamID)ON DELETE NO ACTION,
QuestionID int,constraint EXQ_FK foreign  key (QuestionID) references Question(QuestionID)ON DELETE NO ACTION,
constraint EXQ_PK primary key (ExamID,QuestionID),
orderno  int
);
--\


create Table StudentExam(
StudentExamId int primary Key identity (1,1),
StudentID int,constraint SEX1_FK foreign key (StudentID) references Student(StudentID)ON DELETE NO ACTION,
ExamID int,constraint SEX2_FK foreign key (ExamID) references Exam(ExamID)ON DELETE NO ACTION,
StartDate datetime,
EndDate DateTime,
TotalGrade int
);

--
create table StudentAnswer(
StudentAnswerID int  primary key identity (1,1),
StudentExamID int,constraint SEX_SAN_FK foreign key (StudentExamID) references StudentExam(StudentExamID)ON DELETE NO ACTION,
QuestionID int,constraint Q_SAN_FK foreign key (QuestionID) references Question(QuestionID)ON DELETE NO ACTION,
ChosenOptionID int,constraint CH_OP_SAN_FK foreign key (ChosenOptionID) references [Option](OptionID)ON DELETE NO ACTION
);
