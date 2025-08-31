create table students(student_id int Primary key,name varchar(30),department varchar(30),gender varchar(10),age int,marks int);
select * from students;
-- Question1 diaplay the number of student in each department
select department,count(*) as numbar_of_student
from students
group by department;


-- Question2 write a qury to find the average marks of studnet in each department
select department,avg(marks) as averagemarks
from students
group by department;


-- Question 3 write a query to display the number of male and female students.
select count(gender) as gender_count
from students
group by gender;


-- question 4  write a query to find the maximum marks scored by  students in each department.
select department,max(marks) as max_marks
from students
group by department;

-- question 5 write a query to display the average age of students grouped by department and  gender.
select department,gender,avg(age) as average_age
from students
group by department,gender;

-- question 6 write a query to find the total marks obtaind by student in each department.
select department,sum(marks) as  total_marks
from students
group by department;
-- questin 7 write a query to display the minmum marks obtained by male and female students.
select gender,min(marks) as min_marks
from students
group by gender;
-- quetsion 8 write a query to count the number of students in eachage group.
select age,count(*) as num_students
from students
group by age;

-- Question 9 write a query to display the deparment wise student  count and average marks
select department,count(*)as total_students,avg(marks) average_marks
from students
group by department;

-- Question 10 write a query t find the total number of students group by both department and age.
select department,age,count(student_id) as total_students
from students
group by department,age;