create database Quizzdb;
use Quizzdb;

create table students(

roll_num int auto_increment primary key,
firstname varchar(50),
lastname varchar(50),
username varchar(50),
password varchar(50),
email varchar(50)

);

insert into students (firstname, lastname, username, password, email) values 
('Riya', 'Sharma', 'riya01', 'riya@123', 'riya.sharma@gmail.com'),
('Amit', 'Patil', 'amitp', 'amit123', 'amit.patil@gmail.com'),
('Sneha', 'Desai', 'snehaD', 'sneha456', 'sneha.desai@gmail.com'),
('Karan', 'Kapoor', 'karank', 'karan789', 'karan.kapoor@gmail.com'),
('Pooja', 'Jadhav', 'poojaJ', 'pooja001', 'pooja.jadhav@gmail.com'),
('Rohan', 'Mehta', 'rohanM', 'rohan@111', 'rohan.mehta@gmail.com'),
('Komal', 'Kale', 'komalK', 'komal222', 'komal.kale@gmail.com'),
('Akash', 'Gupta', 'akashG', 'akash333', 'akash.gupta@gmail.com'),
('Nidhi', 'Singh', 'nidhiS', 'nidhi444', 'nidhi.singh@gmail.com'),
('Vivek', 'Chauhan', 'vivekC', 'vivek555', 'vivek.chauhan@gmail.com');


create table questions(
que_num int auto_increment primary key,
question varchar(500),
option1 varchar(250),
option2 varchar(250),
option3 varchar(250),
option4 varchar(250),
answer varchar(250)

);

insert into questions (question, option1, option2, option3, option4, answer) values
('What is Java?', 'A database', 'A programming language', 'An operating system', 'A web browser', 'A programming language'),
('What does JVM stand for?', 'Java Virtual Machine', 'Java Volume Manager', 'Joint Virtual Module', 'Java Version Manager', 'Java Virtual Machine'),
('Which component is used to develop Java applications?', 'JRE', 'JVM', 'JDK', 'JAR', 'JDK'),
('What is a class in Java?', 'A variable', 'A blueprint/template', 'A data type', 'An operator', 'A blueprint/template'),
('What is an object?', 'A function', 'An instance of a class', 'A package', 'A database row', 'An instance of a class'),
('What is a constructor?', 'A method that destroys objects', 'A method that initializes objects', 'A static block', 'A return type', 'A method that initializes objects'),
('Which keyword is used for inheritance?', 'this', 'import', 'extends', 'implements', 'extends'),
('What is method overloading?', 'Same method name, same parameters', 'Different class, same methods', 'Same method name, different parameters', 'Multiple classes calling one method', 'Same method name, different parameters'),
('What is method overriding?', 'Overloading methods', 'Writing duplicate methods', 'Redefining a parent class method in child class', 'Deleting a method', 'Redefining a parent class method in child class'),
('What is encapsulation?', 'Using many classes', 'Wrapping data and methods into one unit', 'Hiding classes', 'Using loops in a class', 'Wrapping data and methods into one unit');


create table result(

id_result int auto_increment primary key,
id_student int,
marks int,
grade varchar(10),
foreign key (id_student) references students(roll_num)

);