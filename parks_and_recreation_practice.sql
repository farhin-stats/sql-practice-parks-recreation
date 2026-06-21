 #Lesson 1: What is SQL and Why Should You Care?---

#SQL = Structured Query Language
#Simply put — it's the language you use to talk to databases.

# if you want to get a specific information
use parks_and_recreation;

select *
from employee_demographics;


 SELECT first_name ,age
 FROM employee_demographics
 ;

SELECT first_name,
 occupation,
 salary,
 salary + 10000 as bonus
 FROM employee_salary
 ;
 
 # PEMDAS
 SELECT first_name,
 occupation,
 salary,
 salary + 10000,
 (salary +10000)*10+10
 from employee_salary;
 
 # DISTINCT - select unique value in the coloumn 
 SELECT DISTINCT  first_name, gender # stands for all columns
 FROM employee_demographics
 ;

select distinct  occupation
 from employee_salary;
 
 
#🎓 Lesson 2: Filtering Data with WHERE
#Right now you can fetch data. But in real jobs, you never want everything. You want specific data.
#That's where WHERE comes in.

use parks_and_recreation;
select *
from employee_demographics
where age> 50;


select *
from employee_salary
where salary > 50000;

select *
from employee_salary
where first_name = 'tom';

SELECT *
 FROM employee_demographics
 WHERE gender != 'female'
;

 #Lesson 3: AND / OR — Multiple Conditions
#Real job scenarios always have more than one condition. That's where AND / OR come in.
#logical operators

#AND — Both conditions must be true

select *
from employee_salary
where salary >= 50000
and dept_id = 1;

#OR — At least one condition must be true
select *
from employee_salary
where occupation = 'city manager'
or salary > 25000;

SELECT *
 FROM employee_salary
 WHERE occupation = 'city manager'  and dept_id = 1 or salary > 50000;
 
 
 #Lesson 4: ORDER BY and LIMIT
#In real jobs, data is never organised the way you want it. You need to sort it and sometimes just see the top results.

#ORDER BY — Sort your results

select first_name , occupation, salary
from employee_salary
order by salary desc;

#LIMIT — Show only top results

select first_name as top_employees , salary AS 'TOP EMPLOYEES'
from employee_salary 
order by salary desc 
limit 5 ;

select first_name , age
from employee_demographics
order by age desc  
limit 5;


#Lesson 5: GROUP BY — The Most Important SQL Concept for Analysts
#This is where you go from just fetching data to actually analysing data.


#COUNT(*)  -- count rows
#SUM(amount)  -- total amount
#AVG(amount)  -- average amount
#MAX(amount)  -- highest value
#MIN(amount)  -- lowest value

use parks_and_recreation;

SELECT GENDER , AVG(age), max(age),min(age)
 FROM employee_demographics
 GROUP BY GENDER;

select first_name , avg(salary),max(salary)
from employee_salary
group by first_name;

SELECT first_name , occupation, salary
 FROM employee_salary
 GROUP BY first_name, occupation , salary
 ;
 
 select occupation , count(*)
 from employee_salary
 group by occupation ;
 
 select occupation , first_name, avg(salary)
 from employee_salary
 group by occupation , first_name ;
 
 
 
select gender, AVG(AGE) AS AVG_AGE
from employee_demographics
group by gender 
having avg(age) > 40 
;


select occupation, avg(salary)
 from employee_salary
 group by occupation
 having avg(salary) > 50000
 ;
 
 select occupation, avg(salary) as avg_salary
 from employee_salary
 group by occupation 
 having avg(salary) >= 20000
;


select distinct  occupation , avg(salary), max(salary), min(salary) 
from employee_salary
group by  occupation;

 select distinct  occupation , avg(salary), max(salary), min(salary) 
from employee_salary
group by  occupation
having avg(salary) >= 50000
order by avg(salary) desc; 


#JOINS — The Most Important SQL Topic for Interviews

#JOINS — The Most Important SQL Topic for Interviews
#So you JOIN them using the common thing


select *
from employee_demographics as demographics
inner join employee_salary as salary
on demographics.employee_id = salary.employee_id;

#Question 1 — Easy

#"Show me first name, occupation and salary of all employees"

#in real jobs when both tables have a column with same name — like first_name exists in both tables — you should specify which table it's coming from:
select 
dem.first_name ,
 sal.occupation,
 sal.salary
from employee_demographics as dem
inner join employee_salary as sal 
on dem.employee_id = sal.employee_id;




#Question 2 — Medium

#"Show me first name, occupation and salary of all employees but only where salary is above 50000"

select 
dem.first_name ,
sal.occupation,
sal.salary
from employee_demographics as dem
inner join employee_salary as sal
on dem.employee_id = sal.employee_id
where salary > 50000;
#"Show me average salary per occupation by joining both tables"

select occupation , round(avg(salary) ,0)
from employee_demographics as dem
inner join employee_salary as sal
on dem.employee_id = sal.employee_id
group by occupation;


#"Show me first name and occupation of employees who are above age 35, ordered by salary highest to lowest"

select 
dem.first_name,
sal.occupation,
age,
salary
from employee_demographics as dem
inner join employee_salary as sal
on dem.employee_id = sal.employee_id
having age > 35 
order by salary desc ;

#LEFT JOIN — Keep everyone from LEFT table
#Give me ALL employees from demographics table — even if they have no salary record"

#If someone has no match in salary table — they still appear but with NULL in salary column.


SELECT dem.first_name, sal.salary
FROM employee_demographics AS dem
LEFT JOIN employee_salary AS sal
ON dem.employee_id = sal.employee_id;


#Show all employees from demographics table with their salary. Include employees even if they don't have a salary record"
#RIGHT JOIN — Same but opposite
#Keeps everyone from the RIGHT table instead.
SELECT dem.first_name, sal.salary
FROM employee_demographics AS dem
RIGHT JOIN employee_salary AS sal
ON dem.employee_id = sal.employee_id;
#That NULL is the mystery employee! 😄
#Someone is getting paid 70000 but has no employee profile in the demographics table!

#As a data analyst your job would be to flag this to your manager:

#"Hey, there's a salary record for an unknown employee — possible data entry error or someone was deleted from the system"

#That's real analytical thinking! 💪





#Show all employees from demographics table with their salary. Include employees even if they don't have a salary record"

select dem.first_name ,sal.salary
from employee_demographics as dem
left join employee_salary as sal
on dem.employee_id = sal.employee_id;

#"Show first name, occupation and salary of all employees from demographics. Only show where salary is above 50000. Include NULLs"

select 
dem.first_name,
sal.occupation,
salary
from employee_demographics as dem
left join employee_salary as sal
on dem.employee_id = sal.employee_id
where salary > 50000 or salary is null;


#union - UNION stacks results of two queries on top of each other vertically.
#"Show first name, occupation, age and salary of all employees. Include everyone from both tables even if no match exists. Order by salary descending"

SELECT dem.first_name, sal.occupation, dem.age, sal.salary
FROM employee_demographics AS dem
LEFT JOIN employee_salary AS sal
ON dem.employee_id = sal.employee_id
UNION
SELECT dem.first_name, sal.occupation, dem.age, sal.salary
FROM employee_demographics AS dem
RIGHT JOIN employee_salary AS sal
ON dem.employee_id = sal.employee_id
ORDER BY salary DESC;


#"Show first_name from employee_demographics combined with first_name from employee_salary using UNION"
#UNION = unique results only
#UNION ALL = everything including duplicates
select 
first_name 
from employee_demographics
union # it removes duplicates 
select
first_name 
from employee_salary;

SELECT first_name
FROM employee_demographics
UNION ALL # it does not remove duplicates
SELECT first_name
FROM employee_salary;


# AS — Aliases
#Instead of boring column names — clean readable headers!
#Very useful when sharing reports with managers who aren't technical! 💪


#"Show first_name as 'Employee Name' and salary as 'Annual Salary' from employee_salary"

select 
first_name as 'Employee Name',
salary as 'Annual Salary '
from employee_salary;

#"Show first_name, salary, and a new column called 'Monthly Salary' which is salary divided by 12"

select
first_name as 'Employee Name',
salary as 'Annual Salary ',
salary / 12 as 'Monthly Salary'
from employee_salary
order by  salary desc;


#WITH — CTEs (Common Table Expressions)
#What problem does it solve?
#Sometimes your query gets really long and complicated. CTE lets you break it into clean readable steps.
#Think of it like saving a mini result first, then using it.

with my_cte as (
select first_name , salary
from employee_salary
where salary> 50000
)
select *
from my_cte;
 WITH MY_CTE AS (
 SELECT FIRST_NAME , OCCUPATION
 FROM employee_salary
 )
 
 select *
 from MY_CTE
 WHERE OCCUPATION = 'OFFICE MANAGER';

#"Use a CTE called 'high_salary' to get all employees with salary above 60000, then select everything from it"

with high_salary as (
select first_name ,
salary 
from employee_salary
where salary > 60000
)
select*
from high_salary;

#Use a CTE to get all employees with salary above 50000, then from that result show only employees above age 35 with their age"


with high_earners as (
select dem.first_name as dem , sal.salary , dem.age
from employee_demographics as dem
inner join employee_salary as sal
on dem.employee_id = sal.employee_id
where sal.salary > 50000
)

select*
from high_earners 
where age > 35;


with cte_example1 as
(select employee_id,gender,birth_date
from employee_demographics
where birth_date >'1985-01-01'
),
 cte_example2 as 
 (
 select employee_id,salary 
 from employee_salary
 where salary > 50000
 )
 
 select *
 from cte_example1
 join cte_example2 
 on cte_example1.employee_id = cte_example2.employee_id;
 
 
with elder_employees as (
select first_name ,
last_name ,
gender,
age
from employee_demographics
)

select*
from elder_employees
where age > 40;

select*
from employee_salary;

#Use a CTE called 'senior_staff' to find all employees above age 40, then from that result show only those with salary above 55000, ordered by salary descending"

with senior_staff as (
select dem.first_name,
age,
salary
from employee_demographics as dem
inner join employee_salary as sal
on dem.employee_id = sal.employee_id
where age > 40
)

select *
from senior_staff
where salary > 50000 
order by salary desc;

#Subqueries — Query inside a Query


select first_name,
salary
from employee_salary
where salary > ( select avg(salary) from employee_salary);

#Show first name, salary, and the average salary of all employees as a separate column called 'Company Average'"

select first_name,
salary,

(select avg(salary)  from employee_salary) as 'company average'
from employee_salary;
#"Show all employees whose salary is above the minimum salary in the company"

select first_name ,
salary
from employee_salary
where salary > (select min(salary) from employee_salary);

#"Show first name and salary of employees who work in the same department as 'Leslie'"

SELECT first_name, salary
FROM employee_salary
WHERE dept_id = (SELECT dept_id 
                 FROM employee_salary 
                 WHERE first_name = 'Leslie');
                 
                 
 select *
 from employee_demographics;
 
 select*
 from employee_salary;
 
 # String Functions in SQL
#These are used constantly in real jobs — cleaning names, formatting text, extracting parts of strings!

SELECT concat(first_name , ' ' , last_name ) as full_name
from employee_demographics;

SELECT upper('leslie');
select lower ('tom');


select first_name , length(first_name ) as name_length
from employee_demographics;

SELECT SUBSTRING(first_name, 1, 3) AS short_name
FROM employee_demographics;

select trim('    leslie       ')
from employee_demographics;

SELECT REPLACE(first_name, 'a', '@')
FROM employee_demographics;

#"Show full name (first + last name combined) for all employees"

select concat( first_name  , ' '  , last_name ) as FULL_NAME
from employee_demographics;

#"Show employee first names in UPPERCASE, along with the length of their name"

SELECT UPPER(first_name) AS upper_name,
       LENGTH(first_name) AS name_length
FROM employee_demographics;


#"Show the first 3 letters of each employee's first name"

select substring(first_name,1,3)
from employee_demographics;

#"Show full name in uppercase, where full name is first_name and last_name combined with a space"

select upper(concat(first_name , ' ' , last_name)) as full_name
from employee_demographics;

#"Replace all occurrences of letter 'a' with '@' in first names"

select replace(first_name, 'a' , '@')
from employee_demographics;

#CASE WHEN — Conditional Logic in SQL
#This is literally IF-ELSE logic inside SQL. Used in almost every real job query

select first_name , salary ,
      CASE 
           WHEN salary > 70000 THEN 'HIGH'
           WHEN salary > 50000 THEN 'MEDIUM'
           else 'LOW'
	END AS salary_category
from employee_salary;
      
      
#"Categorise employees as 'High Earner' if salary > 60000, otherwise 'Low Earner'"

select first_name ,
salary,
       case
             when salary > 60000 then 'high earners'
             else 'low earners '
		end as salary_category
        from employee_salary;
       

#"Show first name, age, and a column called 'Generation' — if age > 50 say 'Boomer', if age between 35-50 say 'Gen X', otherwise say 'Millennial'"

select first_name , age ,

     case
          when age > 50 then 'Boomer'
          when age between 35 and 50 then 'Gen X'
		else 'millenial'
	end as 'Generation'
from employee_demographics;


#Write a query that labels each employee's salary as 'Above Average' or 'Below Average' compared to the company average salary."

select first_name , salary ,

      case
          when salary > (select avg(salary) from employee_salary) then 'Above Average'
          else 'Below Average'
          end as salary_status
from employee_salary;



#"Great answer. Now a follow up — can you modify this query to show three categories instead of two: 'Top Performer' if salary is more than double the average, 'Above Average' if just above average, and 'Below Average' otherwise?"

select first_name, salary ,
       case 
       when salary >  2*(select avg(salary) from employee_salary) then 'Top Performer'
       when salary > (select  avg(salary) from  employee_salary) then 'Above Average '
       else 'Below Average '
       
       end as salary_status
from employee_salary;
       
       
# subqueries

select first_name , salary
from employee_salary
where salary > (select  avg(salary) from employee_salary);

#"Show me the name and salary of the employee who earns the highest salary in the company"

select first_name , salary
from employee_salary
where salary = (select max(salary) from employee_salary);

#"Show the name and salary of the employee who earns the LOWEST salary in the company"

select first_name , salary 
from employee_salary
where salary = (select min(salary) from employee_salary);


# window function
SELECT occupation, AVG(salary)
FROM employee_salary
GROUP BY occupation;


select  first_name , occupation , salary,avg(salary ) over(partition by occupation) as dept_avg
from employee_salary;


#"Show first_name, salary, and a row number ranking employees from highest to lowest salary"
 SELECT first_name, occupation, salary,
    ROW_NUMBER() OVER(ORDER BY salary DESC) AS salary_rank
FROM employee_salary;

select first_name , age ,
row_number() over(order by age asc ) as  age_rank
from employee_demographics;

#Run RANK() instead of ROW_NUMBER() on salary, and check if any two employees tied — do you see a skipped number?"

select first_name , salary ,
rank() over(order by salary desc ) as salary_rank
from employee_salary;

SELECT first_name, salary,
    DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_rank
FROM employee_salary;

select gender , avg(salary)
from employee_demographics dem
join employee_salary sal
on dem.employee_id = sal.employee_id 
group by gender;

select gender , avg(salary) over(partition by gender)
from employee_demographics dem
join employee_salary sal
on dem.employee_id = sal.employee_id;

select distinct gender , sum(salary)  over(partition by gender)
from employee_demographics dem
join employee_salary sal
on dem.employee_id = sal.employee_id ;

select 
dem.first_name ,
sal.occupation,
sal.salary,
row_number() over(order by salary desc)
from employee_demographics dem
join employee_salary sal
on dem.employee_id = sal.employee_id;


select 
dem.first_name ,
sal.occupation,
sal.salary,
rank() over(order by salary desc)
from employee_demographics dem
join employee_salary sal
on dem.employee_id = sal.employee_id;

select first_name , age,
rank() over(order by age asc) as age_rank
from employee_demographics;

SELECT first_name, occupation, salary,
    RANK() OVER(PARTITION BY occupation ORDER BY salary DESC) AS rank_in_occupation
FROM employee_salary;

#PARTITION BY occupation means: "create a separate mini-group for each unique occupation, and rank WITHIN that group."

SELECT first_name, dept_id, salary,
    RANK() OVER(PARTITION BY dept_id ORDER BY salary DESC) AS rank_in_dept
FROM employee_salary;