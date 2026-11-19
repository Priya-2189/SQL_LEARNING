/*CREATE DEFINER=`root`@`localhost` PROCEDURE `get_student_info`( out records int)
BEGIN
select count(*)into records from student where student.age=21;
END*/
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_student_info`( out records int)
BEGIN
select count(*)into records from student where student.age=21;
END