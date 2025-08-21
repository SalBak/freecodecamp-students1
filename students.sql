--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE students;
--
-- Name: students; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE students WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE students OWNER TO freecodecamp;

\connect students

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: courses; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.courses (
    course_id integer NOT NULL,
    course character varying(100) NOT NULL
);


ALTER TABLE public.courses OWNER TO freecodecamp;

--
-- Name: courses_course_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.courses_course_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.courses_course_id_seq OWNER TO freecodecamp;

--
-- Name: courses_course_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.courses_course_id_seq OWNED BY public.courses.course_id;


--
-- Name: majors; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.majors (
    major_id integer NOT NULL,
    major character varying(50) NOT NULL
);


ALTER TABLE public.majors OWNER TO freecodecamp;

--
-- Name: majors_courses; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.majors_courses (
    major_id integer NOT NULL,
    course_id integer NOT NULL
);


ALTER TABLE public.majors_courses OWNER TO freecodecamp;

--
-- Name: majors_major_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.majors_major_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.majors_major_id_seq OWNER TO freecodecamp;

--
-- Name: majors_major_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.majors_major_id_seq OWNED BY public.majors.major_id;


--
-- Name: students; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.students (
    student_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    major_id integer,
    gpa numeric(2,1)
);


ALTER TABLE public.students OWNER TO freecodecamp;

--
-- Name: students_student_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.students_student_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.students_student_id_seq OWNER TO freecodecamp;

--
-- Name: students_student_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.students_student_id_seq OWNED BY public.students.student_id;


--
-- Name: courses course_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.courses ALTER COLUMN course_id SET DEFAULT nextval('public.courses_course_id_seq'::regclass);


--
-- Name: majors major_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.majors ALTER COLUMN major_id SET DEFAULT nextval('public.majors_major_id_seq'::regclass);


--
-- Name: students student_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.students ALTER COLUMN student_id SET DEFAULT nextval('public.students_student_id_seq'::regclass);


--
-- Data for Name: courses; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.courses VALUES (59, 'Data Structures and Algorithms');
INSERT INTO public.courses VALUES (60, 'Web Programming');
INSERT INTO public.courses VALUES (61, 'Database Systems');
INSERT INTO public.courses VALUES (62, 'Computer Networks');
INSERT INTO public.courses VALUES (63, 'SQL');
INSERT INTO public.courses VALUES (64, 'Machine Learning');
INSERT INTO public.courses VALUES (65, 'Computer Systems');
INSERT INTO public.courses VALUES (66, 'Web Applications');
INSERT INTO public.courses VALUES (67, 'Artificial Intelligence');
INSERT INTO public.courses VALUES (68, 'Python');
INSERT INTO public.courses VALUES (69, 'Object-Oriented Programming');
INSERT INTO public.courses VALUES (70, 'Calculus');
INSERT INTO public.courses VALUES (71, 'Game Architecture');
INSERT INTO public.courses VALUES (72, 'Algorithms');
INSERT INTO public.courses VALUES (73, 'UNIX');
INSERT INTO public.courses VALUES (74, 'Server Administration');
INSERT INTO public.courses VALUES (75, 'Network Security');


--
-- Data for Name: majors; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.majors VALUES (65, 'Database Administration');
INSERT INTO public.majors VALUES (66, 'Web Development');
INSERT INTO public.majors VALUES (67, 'Data Science');
INSERT INTO public.majors VALUES (68, 'Network Engineering');
INSERT INTO public.majors VALUES (69, 'Computer Programming');
INSERT INTO public.majors VALUES (70, 'Game Design');
INSERT INTO public.majors VALUES (71, 'System Administration');


--
-- Data for Name: majors_courses; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.majors_courses VALUES (65, 59);
INSERT INTO public.majors_courses VALUES (66, 60);
INSERT INTO public.majors_courses VALUES (65, 61);
INSERT INTO public.majors_courses VALUES (67, 59);
INSERT INTO public.majors_courses VALUES (68, 62);
INSERT INTO public.majors_courses VALUES (65, 63);
INSERT INTO public.majors_courses VALUES (67, 64);
INSERT INTO public.majors_courses VALUES (68, 65);
INSERT INTO public.majors_courses VALUES (69, 62);
INSERT INTO public.majors_courses VALUES (65, 66);
INSERT INTO public.majors_courses VALUES (70, 67);
INSERT INTO public.majors_courses VALUES (67, 68);
INSERT INTO public.majors_courses VALUES (69, 69);
INSERT INTO public.majors_courses VALUES (71, 65);
INSERT INTO public.majors_courses VALUES (70, 70);
INSERT INTO public.majors_courses VALUES (66, 59);
INSERT INTO public.majors_courses VALUES (67, 70);
INSERT INTO public.majors_courses VALUES (66, 69);
INSERT INTO public.majors_courses VALUES (70, 71);
INSERT INTO public.majors_courses VALUES (71, 62);
INSERT INTO public.majors_courses VALUES (70, 72);
INSERT INTO public.majors_courses VALUES (71, 73);
INSERT INTO public.majors_courses VALUES (71, 74);
INSERT INTO public.majors_courses VALUES (69, 65);
INSERT INTO public.majors_courses VALUES (69, 68);
INSERT INTO public.majors_courses VALUES (68, 75);
INSERT INTO public.majors_courses VALUES (66, 66);
INSERT INTO public.majors_courses VALUES (68, 72);


--
-- Data for Name: students; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.students VALUES (5, 'Rhea', 'Kellems', 65, 2.5);
INSERT INTO public.students VALUES (6, 'Emma', 'Gilbert', NULL, NULL);
INSERT INTO public.students VALUES (7, 'Kimberly', 'Whitley', 66, 3.8);
INSERT INTO public.students VALUES (8, 'Jimmy', 'Felipe', 65, 3.7);
INSERT INTO public.students VALUES (9, 'Kyle', 'Stimson', NULL, 2.8);
INSERT INTO public.students VALUES (10, 'Casares', 'Hijo', 70, 4.0);
INSERT INTO public.students VALUES (11, 'Noe', 'Savage', NULL, 3.6);
INSERT INTO public.students VALUES (12, 'Sterling', 'Boss', 70, 3.9);
INSERT INTO public.students VALUES (13, 'Brian', 'Davis', NULL, 2.3);
INSERT INTO public.students VALUES (14, 'Kaija', 'Uronen', 70, 3.7);
INSERT INTO public.students VALUES (15, 'Faye', 'Conn', 70, 2.1);
INSERT INTO public.students VALUES (16, 'Efren', 'Reilly', 66, 3.9);
INSERT INTO public.students VALUES (17, 'Danh', 'Nhung', NULL, 2.4);
INSERT INTO public.students VALUES (18, 'Maxine', 'Hagenes', 65, 2.9);
INSERT INTO public.students VALUES (19, 'Larry', 'Saunders', 67, 2.2);
INSERT INTO public.students VALUES (20, 'Karl', 'Kuhar', 66, NULL);
INSERT INTO public.students VALUES (21, 'Lieke', 'Hazenveld', 70, 3.5);
INSERT INTO public.students VALUES (22, 'Obie', 'Hilpert', 66, NULL);
INSERT INTO public.students VALUES (23, 'Peter', 'Booysen', NULL, 2.9);
INSERT INTO public.students VALUES (24, 'Nathan', 'Turner', 65, 3.3);
INSERT INTO public.students VALUES (25, 'Gerald', 'Osiki', 67, 2.2);
INSERT INTO public.students VALUES (26, 'Vanya', 'Hassanah', 70, 4.0);
INSERT INTO public.students VALUES (27, 'Roxelana', 'Florescu', 65, 3.2);
INSERT INTO public.students VALUES (28, 'Helene', 'Parker', 67, 3.4);
INSERT INTO public.students VALUES (29, 'Mariana', 'Russel', 66, 1.8);
INSERT INTO public.students VALUES (30, 'Ajit', 'Dhungel', NULL, 3.0);
INSERT INTO public.students VALUES (31, 'Mehdi', 'Vandenberghe', 65, 1.9);
INSERT INTO public.students VALUES (32, 'Dejon', 'Howell', 66, 4.0);
INSERT INTO public.students VALUES (33, 'Aliya', 'Gulgowski', 71, 2.6);
INSERT INTO public.students VALUES (34, 'Ana', 'Tupajic', 67, 3.1);
INSERT INTO public.students VALUES (35, 'Hugo', 'Duran', NULL, 3.8);


--
-- Name: courses_course_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.courses_course_id_seq', 75, true);


--
-- Name: majors_major_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.majors_major_id_seq', 71, true);


--
-- Name: students_student_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.students_student_id_seq', 35, true);


--
-- Name: courses courses_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.courses
    ADD CONSTRAINT courses_pkey PRIMARY KEY (course_id);


--
-- Name: majors_courses majors_courses_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.majors_courses
    ADD CONSTRAINT majors_courses_pkey PRIMARY KEY (major_id, course_id);


--
-- Name: majors majors_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.majors
    ADD CONSTRAINT majors_pkey PRIMARY KEY (major_id);


--
-- Name: students students_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_pkey PRIMARY KEY (student_id);


--
-- Name: majors_courses majors_courses_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.majors_courses
    ADD CONSTRAINT majors_courses_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.courses(course_id);


--
-- Name: majors_courses majors_courses_major_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.majors_courses
    ADD CONSTRAINT majors_courses_major_id_fkey FOREIGN KEY (major_id) REFERENCES public.majors(major_id);


--
-- Name: students students_major_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_major_id_fkey FOREIGN KEY (major_id) REFERENCES public.majors(major_id);


--
-- PostgreSQL database dump complete
--

