select  * from  Track_course;

insert into Branch values
(1,'Cairo Branch','Nasr City'),
(2,'Alex Branch','Smouha'),
(3,'Assiut Branch','Assiut City');
---

insert into Track values
(1,'Database Track',1,9),
(2,'Backend .NET Track',1,9),

(3,'Frontend Track',2,6),
(4,'Java Track',2,9),

(5,'Cyber Security Track',3,9),
(6,'Network Track',3,6);
--
insert into Course values
(1,'SQL Server',50,100),
(2,'Database Design',50,100),

(3,'C# Programming',50,100),
(4,'ASP.NET',50,100),

(5,'HTML & CSS',50,100),
(6,'Java Programming',50,100);
--
insert into Track_course values
-- Database Track
(1,1),
(1,2),

-- Backend .NET Track
(2,3),
(2,4),

-- Frontend Track
(3,5),

-- Java Track
(4,6),

-- Cyber Security Track
(5,1),

-- Network Track
(6,2);
--
insert into instructor values
(1,'Ahmed Hassan','ahmed.hassan@iti.com',10),
(2,'Mohamed Adel','mohamed.adel@iti.com',20),
(3,'Sara Ali','sara.ali@iti.com',30);
--
insert into instructor_course values
(1,1),
(1,2),

(2,3),
(2,4),

(3,5),
(3,6);
--
insert into Student values
(1,'Omar Khaled','omar1@gmail.com','01010000001'),
(2,'Youssef Ahmed','youssef@gmail.com','01010000002'),
(3,'Mahmoud Tarek','mahmoud@gmail.com','01010000003'),
(4,'Ali Mostafa','ali@gmail.com','01010000004'),
(5,'Hassan Adel','hassan@gmail.com','01010000005'),

(6,'Karim Samir','karim@gmail.com','01010000006'),
(7,'Amr Nabil','amr@gmail.com','01010000007'),
(8,'Ibrahim Khalil','ibrahim@gmail.com','01010000008'),
(9,'Khaled Fathy','khaled@gmail.com','01010000009'),
(10,'Mina Nader','mina@gmail.com','01010000010'),

(11,'Sara Mohamed','sara1@gmail.com','01010000011'),
(12,'Nour Ahmed','nour@gmail.com','01010000012'),
(13,'Salma Adel','salma@gmail.com','01010000013'),
(14,'Aya Khaled','aya@gmail.com','01010000014'),
(15,'Farah Ali','farah@gmail.com','01010000015'),

(16,'Nada Hassan','nada@gmail.com','01010000016'),
(17,'Laila Samy','laila@gmail.com','01010000017'),
(18,'Mariam Tarek','mariam@gmail.com','01010000018'),
(19,'Dina Nabil','dina@gmail.com','01010000019'),
(20,'Hoda Fathy','hoda@gmail.com','01010000020');
--
insert into Student_Track values

-- Database
(1,1),(2,1),(3,1),(4,1),

-- Backend
(5,2),(6,2),(7,2),

-- Frontend
(8,3),(9,3),(10,3),

-- Java
(11,4),(12,4),(13,4),

-- Cyber Security
(14,5),(15,5),(16,5),

-- Network
(17,6),(18,6),(19,6),(20,6);
--
insert into Question (CourseID,Question_Text,Question_Type) values
(1,'What does SQL stand for?','MCQ'),
(1,'Which command is used to retrieve data?','MCQ'),
(1,'Which clause filters records?','MCQ'),
(1,'Which keyword sorts result?','MCQ'),
(1,'Which command deletes a table?','MCQ'),

(2,'What is normalization?','MCQ'),
(2,'Which normal form removes repeating groups?','MCQ'),
(2,'Primary key must be?','MCQ'),
(2,'Foreign key is used for?','MCQ'),
(2,'Which diagram models database?','MCQ'),

(3,'C# is developed by?','MCQ'),
(3,'Which symbol ends statement in C#?','MCQ'),
(3,'Which keyword defines class?','MCQ'),
(3,'Which method is entry point?','MCQ'),
(3,'C# runs on?','MCQ'),

(4,'ASP.NET is used for?','MCQ'),
(4,'ASP.NET developed by?','MCQ'),
(4,'Which language used with ASP.NET?','MCQ'),
(4,'Which framework supports MVC?','MCQ'),
(4,'ASP.NET runs on?','MCQ'),

(5,'HTML stands for?','MCQ'),
(5,'Which tag creates link?','MCQ'),
(5,'Which tag creates image?','MCQ'),
(5,'CSS used for?','MCQ'),
(5,'Which tag makes paragraph?','MCQ'),

(6,'Java is?','MCQ'),
(6,'Java code runs on?','MCQ'),
(6,'Which keyword creates object?','MCQ'),
(6,'Which method starts program?','MCQ'),
(6,'Java compiled to?','MCQ');
--
insert into Question (CourseID,Question_Text,Question_Type) values
(1,'SQL is used to manage databases','TF'),
(1,'DELETE removes table structure','TF'),
(2,'Primary key can be null','TF'),
(2,'Normalization reduces redundancy','TF'),

(3,'C# is object oriented','TF'),
(3,'C# developed by Microsoft','TF'),
(4,'ASP.NET used for desktop apps','TF'),
(4,'ASP.NET supports MVC pattern','TF'),

(5,'HTML used for structuring web pages','TF'),
(5,'CSS used for database design','TF'),
(6,'Java supports OOP','TF'),
(6,'Java runs on JVM','TF'),

(1,'SELECT used to retrieve data','TF'),
(2,'Foreign key links tables','TF'),
(3,'C# uses semicolon ;','TF'),
(4,'ASP.NET is server side','TF'),
(5,'HTML is programming language','TF'),
(6,'Java supports inheritance','TF'),
(1,'DROP removes table','TF'),
(2,'ERD models database','TF');
--
insert into [Option] (QuestionId,OptionText,OptionOrder)
select QuestionId,'Option A',1 from Question where Question_Type='TF'

insert into [Option] (QuestionId,OptionText,OptionOrder)
select QuestionId,'Option B',2 from Question where Question_Type='MCQ'

insert into [Option] (QuestionId,OptionText,OptionOrder)
select QuestionId,'Option C',3 from Question where Question_Type='MCQ'

insert into [Option] (QuestionId,OptionText,OptionOrder)
select QuestionId,'Option D',4 from Question where Question_Type='MCQ'
--
insert into [Option] (QuestionId,OptionText,OptionOrder)
select QuestionId,'false',2 from Question where Question_Type='TF'
--
insert into ModelAnswer (QuestionID,OptionID)
select q.QuestionId , o.OptionID
from Question q
join [Option] o
on q.QuestionId=o.QuestionId
where o.OptionOrder=1
--
