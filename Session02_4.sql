-- Tạo schema elearning
create schema elearning;

-- Tạo bảng Students trong schema elearning
create table elearning.students (
	student_id serial primary key,
	first_name varchar(50) not null,
	last_name varchar(50) not null,
	email varchar(100) not null unique
);

-- Tạo bảng Instructors trong schema elearning
create table elearning.instructors (
	instructor_id serial not null primary key,
	first_name varchar(50) not null,
	last_name varchar(50) not null,
	email varchar(50) not null unique
);

--Tạo bảng Course trong schema elearning
create table elearning.courses (
	course_id serial primary key,
	course_name varchar(100) not null,
	instructor_id int references elearning.instructors(instructor_id)
);

-- Tạo bảng Enrollments trong schema elearning
create table elearning.enrollments (
	enrollment_id serial primary key,
	student_id int references elearning.students(student_id),
	course_id int references elearning.courses(course_id),
	enroll_date date not null
);

-- Tạo bảng Assignments trong schema elearning
create table elearning.assignments (
	assignment_id serial primary key,
	course_id int references elearning.courses(course_id),
	title varchar(100) not null,
	due_date date not null
);

-- Tạo bảng Submissions trong schema elearning
create table elearning.submissions (
	submission_id serial primary key,
	assignment_id int references elearning.assignments(assignment_id),
	student_id int references elearning.students(student_id),
	submission_date date not null,
	grade numeric(5,2) check (grade between 0 and 100)
);