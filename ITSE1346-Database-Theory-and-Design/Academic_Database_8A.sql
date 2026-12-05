-- ITSE 1346 - Academic Database (from Assignment 8A, Derrick Gibbs-McGlaston)
-- Import into Oracle SQL Developer Data Modeler: File > Import > DDL File
-- Tables are created parents-first so every foreign key has a target.

CREATE TABLE department (
    department_id   NUMBER(10)     NOT NULL,
    name            VARCHAR2(100)  NOT NULL,
    head            VARCHAR2(100),
    CONSTRAINT department_pk PRIMARY KEY (department_id)
);

CREATE TABLE academic_session (
    session_id      NUMBER(10)     NOT NULL,
    name            VARCHAR2(100)  NOT NULL,
    CONSTRAINT academic_session_pk PRIMARY KEY (session_id)
);

CREATE TABLE exam_type (
    exam_type_id    NUMBER(10)     NOT NULL,
    type            VARCHAR2(50)   NOT NULL,
    name            VARCHAR2(100)  NOT NULL,
    description     VARCHAR2(500),
    CONSTRAINT exam_type_pk PRIMARY KEY (exam_type_id)
);

CREATE TABLE faculty (
    faculty_id      NUMBER(10)     NOT NULL,
    first_name      VARCHAR2(50)   NOT NULL,
    last_name       VARCHAR2(50)   NOT NULL,
    email           VARCHAR2(100)  NOT NULL,
    department_id   NUMBER(10)     NOT NULL,
    CONSTRAINT faculty_pk PRIMARY KEY (faculty_id),
    CONSTRAINT faculty_email_uk UNIQUE (email),
    CONSTRAINT faculty_department_fk FOREIGN KEY (department_id)
        REFERENCES department (department_id)
);

CREATE TABLE student (
    student_id         NUMBER(10)     NOT NULL,
    first_name         VARCHAR2(50)   NOT NULL,
    last_name          VARCHAR2(50)   NOT NULL,
    registration_year  NUMBER(4)      NOT NULL,
    email              VARCHAR2(100)  NOT NULL,
    department_id      NUMBER(10)     NOT NULL,
    CONSTRAINT student_pk PRIMARY KEY (student_id),
    CONSTRAINT student_email_uk UNIQUE (email),
    CONSTRAINT student_department_fk FOREIGN KEY (department_id)
        REFERENCES department (department_id)
);

CREATE TABLE course (
    course_id       NUMBER(10)     NOT NULL,
    name            VARCHAR2(100)  NOT NULL,
    department_id   NUMBER(10)     NOT NULL,
    faculty_id      NUMBER(10)     NOT NULL,
    CONSTRAINT course_pk PRIMARY KEY (course_id),
    CONSTRAINT course_department_fk FOREIGN KEY (department_id)
        REFERENCES department (department_id),
    CONSTRAINT course_faculty_fk FOREIGN KEY (faculty_id)
        REFERENCES faculty (faculty_id)
);

CREATE TABLE exam (
    exam_id         NUMBER(10)     NOT NULL,
    exam_type_id    NUMBER(10)     NOT NULL,
    session_id      NUMBER(10)     NOT NULL,
    start_date      DATE           NOT NULL,
    CONSTRAINT exam_pk PRIMARY KEY (exam_id),
    CONSTRAINT exam_exam_type_fk FOREIGN KEY (exam_type_id)
        REFERENCES exam_type (exam_type_id),
    CONSTRAINT exam_session_fk FOREIGN KEY (session_id)
        REFERENCES academic_session (session_id)
);

CREATE TABLE faculty_login_detail (
    login_id          NUMBER(10)   NOT NULL,
    faculty_id        NUMBER(10)   NOT NULL,
    login_date_time   TIMESTAMP    NOT NULL,
    logout_date_time  TIMESTAMP,
    CONSTRAINT faculty_login_detail_pk PRIMARY KEY (login_id),
    CONSTRAINT faculty_login_faculty_fk FOREIGN KEY (faculty_id)
        REFERENCES faculty (faculty_id)
);

CREATE TABLE faculty_course_detail (
    faculty_course_id  NUMBER(10)  NOT NULL,
    faculty_id         NUMBER(10)  NOT NULL,
    course_id          NUMBER(10)  NOT NULL,
    contact_hours      NUMBER(4)   NOT NULL,
    CONSTRAINT faculty_course_detail_pk PRIMARY KEY (faculty_course_id),
    CONSTRAINT fac_course_faculty_fk FOREIGN KEY (faculty_id)
        REFERENCES faculty (faculty_id),
    CONSTRAINT fac_course_course_fk FOREIGN KEY (course_id)
        REFERENCES course (course_id)
);

CREATE TABLE course_online (
    online_id       NUMBER(10)     NOT NULL,
    course_id       NUMBER(10)     NOT NULL,
    login_id        VARCHAR2(50)   NOT NULL,
    password        VARCHAR2(50)   NOT NULL,
    CONSTRAINT course_online_pk PRIMARY KEY (online_id),
    CONSTRAINT course_online_course_fk FOREIGN KEY (course_id)
        REFERENCES course (course_id)
);

CREATE TABLE course_seated (
    seated_id       NUMBER(10)     NOT NULL,
    course_id       NUMBER(10)     NOT NULL,
    building        VARCHAR2(50)   NOT NULL,
    room            VARCHAR2(20)   NOT NULL,
    date_time       DATE           NOT NULL,
    CONSTRAINT course_seated_pk PRIMARY KEY (seated_id),
    CONSTRAINT course_seated_course_fk FOREIGN KEY (course_id)
        REFERENCES course (course_id)
);

CREATE TABLE parent_information (
    parent_id            NUMBER(10)    NOT NULL,
    student_id           NUMBER(10)    NOT NULL,
    parent_1_first_name  VARCHAR2(50)  NOT NULL,
    parent_1_last_name   VARCHAR2(50)  NOT NULL,
    parent_2_first_name  VARCHAR2(50),
    parent_2_last_name   VARCHAR2(50),
    CONSTRAINT parent_information_pk PRIMARY KEY (parent_id),
    CONSTRAINT parent_info_student_fk FOREIGN KEY (student_id)
        REFERENCES student (student_id)
);

CREATE TABLE student_course_detail (
    enrollment_id   NUMBER(10)     NOT NULL,
    student_id      NUMBER(10)     NOT NULL,
    course_id       NUMBER(10)     NOT NULL,
    session_id      NUMBER(10)     NOT NULL,
    grade           VARCHAR2(2),
    CONSTRAINT student_course_detail_pk PRIMARY KEY (enrollment_id),
    CONSTRAINT stu_course_student_fk FOREIGN KEY (student_id)
        REFERENCES student (student_id),
    CONSTRAINT stu_course_course_fk FOREIGN KEY (course_id)
        REFERENCES course (course_id),
    CONSTRAINT stu_course_session_fk FOREIGN KEY (session_id)
        REFERENCES academic_session (session_id)
);

CREATE TABLE student_attendance (
    attendance_id     NUMBER(10)   NOT NULL,
    student_id        NUMBER(10)   NOT NULL,
    session_id        NUMBER(10)   NOT NULL,
    working_days      NUMBER(3)    NOT NULL,
    days_off          NUMBER(3)    NOT NULL,
    exam_eligibility  VARCHAR2(3)  NOT NULL,
    CONSTRAINT student_attendance_pk PRIMARY KEY (attendance_id),
    CONSTRAINT attendance_student_fk FOREIGN KEY (student_id)
        REFERENCES student (student_id),
    CONSTRAINT attendance_session_fk FOREIGN KEY (session_id)
        REFERENCES academic_session (session_id)
);

CREATE TABLE exam_result (
    result_id       NUMBER(10)     NOT NULL,
    exam_id         NUMBER(10)     NOT NULL,
    student_id      NUMBER(10)     NOT NULL,
    course_id       NUMBER(10)     NOT NULL,
    grade           VARCHAR2(2)    NOT NULL,
    CONSTRAINT exam_result_pk PRIMARY KEY (result_id),
    CONSTRAINT exam_result_exam_fk FOREIGN KEY (exam_id)
        REFERENCES exam (exam_id),
    CONSTRAINT exam_result_student_fk FOREIGN KEY (student_id)
        REFERENCES student (student_id),
    CONSTRAINT exam_result_course_fk FOREIGN KEY (course_id)
        REFERENCES course (course_id)
);
