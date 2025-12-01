CREATE DATABASE university;
GO

USE university;
GO

CREATE TABLE department (
    dept_name VARCHAR(50),
    building VARCHAR(50),
    budget NUMERIC(12,2),
    PRIMARY KEY (dept_name)
);

CREATE TABLE instructor (
    ID CHAR(9),
    name VARCHAR(50),
    dept_name VARCHAR(50),
    salary NUMERIC(8,2),
    PRIMARY KEY (ID),
    FOREIGN KEY (dept_name) REFERENCES department(dept_name)
);

CREATE TABLE student (
    ID CHAR(9),
    name VARCHAR(50),
    dept_name VARCHAR(50),
    tot_cred NUMERIC(3,0),
    PRIMARY KEY (ID),
    FOREIGN KEY (dept_name) REFERENCES department(dept_name)
);

CREATE TABLE advisor (
    s_ID CHAR(9),
    i_ID CHAR(9),
    PRIMARY KEY (s_ID, i_ID),
    FOREIGN KEY (s_ID) REFERENCES student(ID),
    FOREIGN KEY (i_ID) REFERENCES instructor(ID)
);

CREATE TABLE course (
    course_id CHAR(10),
    title VARCHAR(50),
    dept_name VARCHAR(50),
    credits NUMERIC(2,1),
    PRIMARY KEY (course_id),
    FOREIGN KEY (dept_name) REFERENCES department(dept_name)
);

CREATE TABLE classroom (
    building VARCHAR(50),
    room_number CHAR(10),
    capacity NUMERIC(4,0),
    PRIMARY KEY (building, room_number)
);

CREATE TABLE time_slot (
    time_slot_id CHAR(10) PRIMARY KEY,
    day VARCHAR(10),
    start_time TIME,
    end_time TIME
);

CREATE TABLE section (
    course_id CHAR(10),
    sec_id CHAR(8),
    semester VARCHAR(10),
    year NUMERIC(4,0),
    building VARCHAR(50),
    room_number CHAR(10),
    time_slot_id CHAR(10),
    PRIMARY KEY (course_id, sec_id, semester, year),
    FOREIGN KEY (course_id) REFERENCES course(course_id),
    FOREIGN KEY (building, room_number) REFERENCES classroom(building, room_number),
    FOREIGN KEY (time_slot_id) REFERENCES time_slot(time_slot_id)
);

CREATE TABLE teaches (
    ID CHAR(9),
    course_id CHAR(10),
    sec_id CHAR(8),
    semester VARCHAR(10),
    year NUMERIC(4,0),
    PRIMARY KEY (ID, course_id, sec_id, semester, year),
    FOREIGN KEY (ID) REFERENCES instructor(ID),
    FOREIGN KEY (course_id, sec_id, semester, year) REFERENCES section(course_id, sec_id, semester, year)
);

CREATE TABLE takes (
    ID CHAR(9),
    course_id CHAR(10),
    sec_id CHAR(8),
    semester VARCHAR(10),
    year NUMERIC(4,0),
    grade CHAR(2),
    PRIMARY KEY (ID, course_id, sec_id, semester, year),
    FOREIGN KEY (ID) REFERENCES student(ID),
    FOREIGN KEY (course_id, sec_id, semester, year) REFERENCES section(course_id, sec_id, semester, year)
);

CREATE TABLE prereq (
    course_id CHAR(10),
    prereq_id CHAR(10),
    PRIMARY KEY (course_id, prereq_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id),
    FOREIGN KEY (prereq_id) REFERENCES course(course_id)
);

