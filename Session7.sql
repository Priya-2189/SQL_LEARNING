#Stored Procedures
/*
Stored prodcedures can be reused again and again
*/
use sql_practice;
select age from student;
call get_student_info(21);
call get_student_info(@records);
select @records as totalrecords;
call get_student_info(@records,20);
select @records as totalrecords;
