--
-- PostgreSQL database dump
--

\restrict m9hmfpMyUQNyn7MjUecUzU2vJGcDrEjtUJpzA7uVgeuJz8CiIC4QLdifk8thkTd

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: contact_info; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.contact_info AS (
	phone character varying(20),
	email character varying(100)
);


ALTER TYPE public.contact_info OWNER TO postgres;

--
-- Name: gender_type; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.gender_type AS ENUM (
    'Male',
    'Female'
);


ALTER TYPE public.gender_type OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: academic_event; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.academic_event (
    event_id integer NOT NULL,
    event_name character varying(100),
    event_date date,
    location character varying(100)
);


ALTER TABLE public.academic_event OWNER TO postgres;

--
-- Name: academic_event_event_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.academic_event_event_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.academic_event_event_id_seq OWNER TO postgres;

--
-- Name: academic_event_event_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.academic_event_event_id_seq OWNED BY public.academic_event.event_id;


--
-- Name: person; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.person (
    person_id integer NOT NULL,
    first_name character varying(50),
    last_name character varying(50),
    gender public.gender_type,
    address text,
    contact public.contact_info
);


ALTER TABLE public.person OWNER TO postgres;

--
-- Name: student; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.student (
    student_number character varying(20),
    year_of_study integer,
    department_name character varying(100)
)
INHERITS (public.person);


ALTER TABLE public.student OWNER TO postgres;

--
-- Name: allstudents; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.allstudents AS
 SELECT person_id,
    first_name,
    last_name,
    gender,
    address,
    contact,
    student_number,
    year_of_study,
    department_name
   FROM public.student;


ALTER VIEW public.allstudents OWNER TO postgres;

--
-- Name: attendance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.attendance (
    attendance_id integer NOT NULL,
    student_id integer,
    course_id integer,
    attendance_date date,
    status character varying(20)
);


ALTER TABLE public.attendance OWNER TO postgres;

--
-- Name: attendance_attendance_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.attendance_attendance_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.attendance_attendance_id_seq OWNER TO postgres;

--
-- Name: attendance_attendance_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.attendance_attendance_id_seq OWNED BY public.attendance.attendance_id;


--
-- Name: enrollment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enrollment (
    enrollment_id integer NOT NULL,
    student_id integer,
    course_id integer,
    enrollment_date date DEFAULT CURRENT_DATE
);


ALTER TABLE public.enrollment OWNER TO postgres;

--
-- Name: averagestudentspercourse; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.averagestudentspercourse AS
 SELECT avg(student_count) AS avg_students
   FROM ( SELECT count(enrollment.student_id) AS student_count
           FROM public.enrollment
          GROUP BY enrollment.course_id) course_stats;


ALTER VIEW public.averagestudentspercourse OWNER TO postgres;

--
-- Name: classroom; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.classroom (
    classroom_id integer NOT NULL,
    room_name character varying(50),
    building character varying(50),
    capacity integer
);


ALTER TABLE public.classroom OWNER TO postgres;

--
-- Name: classroom_classroom_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.classroom_classroom_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.classroom_classroom_id_seq OWNER TO postgres;

--
-- Name: classroom_classroom_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.classroom_classroom_id_seq OWNED BY public.classroom.classroom_id;


--
-- Name: course; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.course (
    course_id integer NOT NULL,
    course_code character varying(20),
    course_name character varying(100),
    credits integer,
    department_id integer,
    lecturer_id integer
);


ALTER TABLE public.course OWNER TO postgres;

--
-- Name: course_course_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.course_course_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.course_course_id_seq OWNER TO postgres;

--
-- Name: course_course_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.course_course_id_seq OWNED BY public.course.course_id;


--
-- Name: coursesnostudents; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.coursesnostudents AS
 SELECT course_id,
    course_code,
    course_name,
    credits,
    department_id,
    lecturer_id
   FROM public.course
  WHERE (NOT (course_id IN ( SELECT enrollment.course_id
           FROM public.enrollment)));


ALTER VIEW public.coursesnostudents OWNER TO postgres;

--
-- Name: department; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.department (
    department_id integer NOT NULL,
    department_name character varying(100),
    faculty_id integer
);


ALTER TABLE public.department OWNER TO postgres;

--
-- Name: department_department_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.department_department_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.department_department_id_seq OWNER TO postgres;

--
-- Name: department_department_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.department_department_id_seq OWNED BY public.department.department_id;


--
-- Name: faculty; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.faculty (
    faculty_id integer NOT NULL,
    faculty_name character varying(100)
);


ALTER TABLE public.faculty OWNER TO postgres;

--
-- Name: departmentsfaculty; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.departmentsfaculty AS
 SELECT d.department_name,
    f.faculty_name
   FROM (public.department d
     JOIN public.faculty f ON ((d.faculty_id = f.faculty_id)));


ALTER VIEW public.departmentsfaculty OWNER TO postgres;

--
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.enrollment_enrollment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.enrollment_enrollment_id_seq OWNER TO postgres;

--
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.enrollment_enrollment_id_seq OWNED BY public.enrollment.enrollment_id;


--
-- Name: eventsparticipationlist; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.eventsparticipationlist AS
 SELECT event_id,
    event_name,
    event_date,
    location
   FROM public.academic_event;


ALTER VIEW public.eventsparticipationlist OWNER TO postgres;

--
-- Name: faculty_faculty_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.faculty_faculty_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.faculty_faculty_id_seq OWNER TO postgres;

--
-- Name: faculty_faculty_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.faculty_faculty_id_seq OWNED BY public.faculty.faculty_id;


--
-- Name: laboratory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.laboratory (
    lab_id integer NOT NULL,
    lab_name character varying(100),
    building character varying(50),
    capacity integer
);


ALTER TABLE public.laboratory OWNER TO postgres;

--
-- Name: laboratory_lab_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.laboratory_lab_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.laboratory_lab_id_seq OWNER TO postgres;

--
-- Name: laboratory_lab_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.laboratory_lab_id_seq OWNED BY public.laboratory.lab_id;


--
-- Name: lecturer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.lecturer (
    employee_number character varying(20),
    specialization character varying(100),
    rank character varying(50),
    phone_numbers text[]
)
INHERITS (public.person);


ALTER TABLE public.lecturer OWNER TO postgres;

--
-- Name: lecturerswhoteachcourses; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.lecturerswhoteachcourses AS
 SELECT l.first_name,
    l.last_name,
    c.course_name
   FROM (public.lecturer l
     JOIN public.course c ON ((l.person_id = c.lecturer_id)));


ALTER VIEW public.lecturerswhoteachcourses OWNER TO postgres;

--
-- Name: person_person_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.person_person_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.person_person_id_seq OWNER TO postgres;

--
-- Name: person_person_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.person_person_id_seq OWNED BY public.person.person_id;


--
-- Name: research_project; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.research_project (
    project_id integer NOT NULL,
    project_title character varying(200),
    supervisor_id integer,
    metadata jsonb
);


ALTER TABLE public.research_project OWNER TO postgres;

--
-- Name: research_project_project_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.research_project_project_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.research_project_project_id_seq OWNER TO postgres;

--
-- Name: research_project_project_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.research_project_project_id_seq OWNED BY public.research_project.project_id;


--
-- Name: researchprojectswithsupervisors; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.researchprojectswithsupervisors AS
 SELECT r.project_title,
    l.first_name AS supervisor
   FROM (public.research_project r
     JOIN public.lecturer l ON ((r.supervisor_id = l.person_id)));


ALTER VIEW public.researchprojectswithsupervisors OWNER TO postgres;

--
-- Name: resource; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.resource (
    resource_id integer NOT NULL,
    resource_name character varying(100),
    quantity integer,
    department_id integer
);


ALTER TABLE public.resource OWNER TO postgres;

--
-- Name: resource_resource_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.resource_resource_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.resource_resource_id_seq OWNER TO postgres;

--
-- Name: resource_resource_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.resource_resource_id_seq OWNED BY public.resource.resource_id;


--
-- Name: software_engineering; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.software_engineering AS
 SELECT first_name,
    last_name,
    student_number
   FROM public.student;


ALTER VIEW public.software_engineering OWNER TO postgres;

--
-- Name: studentattendancereport; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.studentattendancereport AS
 SELECT s.first_name,
    s.last_name,
    a.status,
    a.attendance_date
   FROM (public.student s
     JOIN public.attendance a ON ((s.person_id = a.student_id)));


ALTER VIEW public.studentattendancereport OWNER TO postgres;

--
-- Name: students_enrollment_course; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.students_enrollment_course AS
 SELECT s.first_name,
    s.last_name,
    c.course_name
   FROM ((public.student s
     JOIN public.enrollment e ON ((s.person_id = e.student_id)))
     JOIN public.course c ON ((e.course_id = c.course_id)));


ALTER VIEW public.students_enrollment_course OWNER TO postgres;

--
-- Name: studentsenrolledcourse; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.studentsenrolledcourse AS
 SELECT person_id,
    first_name,
    last_name,
    gender,
    address,
    contact,
    student_number,
    year_of_study,
    department_name
   FROM public.student
  WHERE (NOT (person_id IN ( SELECT enrollment.student_id
           FROM public.enrollment)));


ALTER VIEW public.studentsenrolledcourse OWNER TO postgres;

--
-- Name: studentspercourse; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.studentspercourse AS
 SELECT c.course_name,
    count(e.student_id) AS total_students
   FROM (public.course c
     LEFT JOIN public.enrollment e ON ((c.course_id = e.course_id)))
  GROUP BY c.course_name;


ALTER VIEW public.studentspercourse OWNER TO postgres;

--
-- Name: studentsthancourses; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.studentsthancourses AS
 SELECT student_id,
    count(course_id) AS total_courses
   FROM public.enrollment
  GROUP BY student_id
 HAVING (count(course_id) > 2);


ALTER VIEW public.studentsthancourses OWNER TO postgres;

--
-- Name: topdepartmentsbystudentcount; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.topdepartmentsbystudentcount AS
 SELECT department_name,
    count(*) AS total_students
   FROM public.student
  GROUP BY department_name
  ORDER BY (count(*)) DESC;


ALTER VIEW public.topdepartmentsbystudentcount OWNER TO postgres;

--
-- Name: academic_event event_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_event ALTER COLUMN event_id SET DEFAULT nextval('public.academic_event_event_id_seq'::regclass);


--
-- Name: attendance attendance_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance ALTER COLUMN attendance_id SET DEFAULT nextval('public.attendance_attendance_id_seq'::regclass);


--
-- Name: classroom classroom_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classroom ALTER COLUMN classroom_id SET DEFAULT nextval('public.classroom_classroom_id_seq'::regclass);


--
-- Name: course course_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course ALTER COLUMN course_id SET DEFAULT nextval('public.course_course_id_seq'::regclass);


--
-- Name: department department_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department ALTER COLUMN department_id SET DEFAULT nextval('public.department_department_id_seq'::regclass);


--
-- Name: enrollment enrollment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollment ALTER COLUMN enrollment_id SET DEFAULT nextval('public.enrollment_enrollment_id_seq'::regclass);


--
-- Name: faculty faculty_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculty ALTER COLUMN faculty_id SET DEFAULT nextval('public.faculty_faculty_id_seq'::regclass);


--
-- Name: laboratory lab_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratory ALTER COLUMN lab_id SET DEFAULT nextval('public.laboratory_lab_id_seq'::regclass);


--
-- Name: lecturer person_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturer ALTER COLUMN person_id SET DEFAULT nextval('public.person_person_id_seq'::regclass);


--
-- Name: person person_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.person ALTER COLUMN person_id SET DEFAULT nextval('public.person_person_id_seq'::regclass);


--
-- Name: research_project project_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_project ALTER COLUMN project_id SET DEFAULT nextval('public.research_project_project_id_seq'::regclass);


--
-- Name: resource resource_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resource ALTER COLUMN resource_id SET DEFAULT nextval('public.resource_resource_id_seq'::regclass);


--
-- Name: student person_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student ALTER COLUMN person_id SET DEFAULT nextval('public.person_person_id_seq'::regclass);


--
-- Data for Name: academic_event; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.academic_event (event_id, event_name, event_date, location) FROM stdin;
1	Tech Conference	2026-06-20	ULK Hall A
2	AI Workshop	2026-07-10	Lab 1
3	Research Day	2026-08-01	Main Hall
4	Tech Conference	2026-06-20	ULK Hall A
5	AI Workshop	2026-07-10	Lab 1
6	Research Day	2026-08-01	Main Hall
\.


--
-- Data for Name: attendance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.attendance (attendance_id, student_id, course_id, attendance_date, status) FROM stdin;
1	4	1	2026-06-16	Present
2	5	1	2026-06-16	Present
3	6	1	2026-06-16	Absent
4	7	1	2026-06-16	Present
5	8	1	2026-06-16	Present
6	9	1	2026-06-16	Present
7	10	1	2026-06-16	Present
8	11	1	2026-06-16	Present
9	12	1	2026-06-16	Present
10	13	1	2026-06-16	Absent
11	14	1	2026-06-16	Present
12	15	1	2026-06-16	Present
13	16	1	2026-06-16	Present
14	17	1	2026-06-16	Absent
15	18	1	2026-06-16	Present
16	19	1	2026-06-16	Absent
17	20	1	2026-06-16	Present
18	21	1	2026-06-16	Present
19	22	1	2026-06-16	Absent
20	23	1	2026-06-16	Present
21	24	1	2026-06-16	Present
22	25	1	2026-06-16	Present
23	26	1	2026-06-16	Absent
24	27	1	2026-06-16	Present
25	28	1	2026-06-16	Present
26	29	1	2026-06-16	Present
27	30	1	2026-06-16	Absent
28	31	1	2026-06-16	Present
29	32	1	2026-06-16	Absent
30	33	1	2026-06-16	Present
31	34	1	2026-06-16	Present
32	35	1	2026-06-16	Present
33	36	1	2026-06-16	Present
34	37	1	2026-06-16	Present
35	38	1	2026-06-16	Present
36	39	1	2026-06-16	Absent
37	40	1	2026-06-16	Absent
38	41	1	2026-06-16	Present
39	42	1	2026-06-16	Absent
40	43	1	2026-06-16	Present
41	44	1	2026-06-16	Present
42	45	1	2026-06-16	Present
43	46	1	2026-06-16	Present
44	47	1	2026-06-16	Present
45	48	1	2026-06-16	Absent
46	49	1	2026-06-16	Present
47	50	1	2026-06-16	Present
48	51	1	2026-06-16	Absent
49	52	1	2026-06-16	Absent
50	53	1	2026-06-16	Present
51	54	1	2026-06-16	Absent
52	55	1	2026-06-16	Absent
53	56	1	2026-06-16	Absent
54	57	1	2026-06-16	Present
55	58	1	2026-06-16	Present
56	59	1	2026-06-16	Absent
57	60	1	2026-06-16	Present
58	61	1	2026-06-16	Present
59	62	1	2026-06-16	Present
60	63	1	2026-06-16	Present
61	64	1	2026-06-16	Absent
62	65	1	2026-06-16	Present
63	66	1	2026-06-16	Present
64	67	1	2026-06-16	Present
65	68	1	2026-06-16	Present
66	69	1	2026-06-16	Present
67	70	1	2026-06-16	Absent
68	71	1	2026-06-16	Present
69	72	1	2026-06-16	Present
70	73	1	2026-06-16	Present
71	74	1	2026-06-16	Present
72	75	1	2026-06-16	Present
73	76	1	2026-06-16	Present
74	77	1	2026-06-16	Present
75	78	1	2026-06-16	Absent
76	79	1	2026-06-16	Present
77	80	1	2026-06-16	Present
78	81	1	2026-06-16	Present
79	82	1	2026-06-16	Present
80	83	1	2026-06-16	Present
81	84	1	2026-06-16	Present
82	85	1	2026-06-16	Present
83	86	1	2026-06-16	Present
84	87	1	2026-06-16	Present
85	88	1	2026-06-16	Absent
86	89	1	2026-06-16	Present
87	90	1	2026-06-16	Absent
88	91	1	2026-06-16	Present
89	92	1	2026-06-16	Present
90	93	1	2026-06-16	Present
91	94	1	2026-06-16	Present
92	95	1	2026-06-16	Absent
93	96	1	2026-06-16	Present
94	97	1	2026-06-16	Present
95	98	1	2026-06-16	Present
96	99	1	2026-06-16	Absent
97	100	1	2026-06-16	Present
98	101	1	2026-06-16	Present
99	102	1	2026-06-16	Absent
100	103	1	2026-06-16	Present
101	4	2	2026-06-16	Present
102	5	2	2026-06-16	Present
103	6	2	2026-06-16	Present
104	7	2	2026-06-16	Present
105	8	2	2026-06-16	Present
106	9	2	2026-06-16	Present
107	10	2	2026-06-16	Present
108	11	2	2026-06-16	Present
109	12	2	2026-06-16	Absent
110	13	2	2026-06-16	Present
111	14	2	2026-06-16	Present
112	15	2	2026-06-16	Present
113	16	2	2026-06-16	Present
114	17	2	2026-06-16	Absent
115	18	2	2026-06-16	Present
116	19	2	2026-06-16	Present
117	20	2	2026-06-16	Present
118	21	2	2026-06-16	Absent
119	22	2	2026-06-16	Present
120	23	2	2026-06-16	Present
121	24	2	2026-06-16	Absent
122	25	2	2026-06-16	Present
123	26	2	2026-06-16	Absent
124	27	2	2026-06-16	Present
125	28	2	2026-06-16	Present
126	29	2	2026-06-16	Present
127	30	2	2026-06-16	Present
128	31	2	2026-06-16	Present
129	32	2	2026-06-16	Present
130	33	2	2026-06-16	Present
131	34	2	2026-06-16	Present
132	35	2	2026-06-16	Present
133	36	2	2026-06-16	Present
134	37	2	2026-06-16	Present
135	38	2	2026-06-16	Absent
136	39	2	2026-06-16	Present
137	40	2	2026-06-16	Present
138	41	2	2026-06-16	Absent
139	42	2	2026-06-16	Present
140	43	2	2026-06-16	Absent
141	44	2	2026-06-16	Present
142	45	2	2026-06-16	Present
143	46	2	2026-06-16	Present
144	47	2	2026-06-16	Present
145	48	2	2026-06-16	Present
146	49	2	2026-06-16	Present
147	50	2	2026-06-16	Present
148	51	2	2026-06-16	Present
149	52	2	2026-06-16	Present
150	53	2	2026-06-16	Present
\.


--
-- Data for Name: classroom; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.classroom (classroom_id, room_name, building, capacity) FROM stdin;
\.


--
-- Data for Name: course; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.course (course_id, course_code, course_name, credits, department_id, lecturer_id) FROM stdin;
1	SE101	Introduction to Programming	3	1	1
2	SE201	Software Engineering	4	1	2
3	DBM301	Database Systems	4	1	1
4	IT201	Computer Networks	3	2	3
5	ACC101	Financial Accounting	3	3	1
\.


--
-- Data for Name: department; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.department (department_id, department_name, faculty_id) FROM stdin;
1	Software Engineering	1
2	Information Technology	1
3	Business Administration	2
4	Accounting	2
\.


--
-- Data for Name: enrollment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enrollment (enrollment_id, student_id, course_id, enrollment_date) FROM stdin;
1	4	1	2026-06-16
2	5	1	2026-06-16
3	6	1	2026-06-16
4	7	1	2026-06-16
5	8	1	2026-06-16
6	9	1	2026-06-16
7	10	1	2026-06-16
8	11	1	2026-06-16
9	12	1	2026-06-16
10	13	1	2026-06-16
11	14	1	2026-06-16
12	15	1	2026-06-16
13	16	1	2026-06-16
14	17	1	2026-06-16
15	18	1	2026-06-16
16	19	1	2026-06-16
17	20	1	2026-06-16
18	21	1	2026-06-16
19	22	1	2026-06-16
20	23	1	2026-06-16
21	24	1	2026-06-16
22	25	1	2026-06-16
23	26	1	2026-06-16
24	27	1	2026-06-16
25	28	1	2026-06-16
26	29	1	2026-06-16
27	30	1	2026-06-16
28	31	1	2026-06-16
29	32	1	2026-06-16
30	33	1	2026-06-16
31	34	1	2026-06-16
32	35	1	2026-06-16
33	36	1	2026-06-16
34	37	1	2026-06-16
35	38	1	2026-06-16
36	39	1	2026-06-16
37	40	1	2026-06-16
38	41	1	2026-06-16
39	42	1	2026-06-16
40	43	1	2026-06-16
41	44	1	2026-06-16
42	45	1	2026-06-16
43	46	1	2026-06-16
44	47	1	2026-06-16
45	48	1	2026-06-16
46	49	1	2026-06-16
47	50	1	2026-06-16
48	51	1	2026-06-16
49	52	1	2026-06-16
50	53	1	2026-06-16
51	54	1	2026-06-16
52	55	1	2026-06-16
53	56	1	2026-06-16
54	57	1	2026-06-16
55	58	1	2026-06-16
56	59	1	2026-06-16
57	60	1	2026-06-16
58	61	1	2026-06-16
59	62	1	2026-06-16
60	63	1	2026-06-16
61	64	1	2026-06-16
62	65	1	2026-06-16
63	66	1	2026-06-16
64	67	1	2026-06-16
65	68	1	2026-06-16
66	69	1	2026-06-16
67	70	1	2026-06-16
68	71	1	2026-06-16
69	72	1	2026-06-16
70	73	1	2026-06-16
71	74	1	2026-06-16
72	75	1	2026-06-16
73	76	1	2026-06-16
74	77	1	2026-06-16
75	78	1	2026-06-16
76	79	1	2026-06-16
77	80	1	2026-06-16
78	81	1	2026-06-16
79	82	1	2026-06-16
80	83	1	2026-06-16
81	84	1	2026-06-16
82	85	1	2026-06-16
83	86	1	2026-06-16
84	87	1	2026-06-16
85	88	1	2026-06-16
86	89	1	2026-06-16
87	90	1	2026-06-16
88	91	1	2026-06-16
89	92	1	2026-06-16
90	93	1	2026-06-16
91	94	1	2026-06-16
92	95	1	2026-06-16
93	96	1	2026-06-16
94	97	1	2026-06-16
95	98	1	2026-06-16
96	99	1	2026-06-16
97	100	1	2026-06-16
98	101	1	2026-06-16
99	102	1	2026-06-16
100	103	1	2026-06-16
101	4	2	2026-06-16
102	5	2	2026-06-16
103	6	2	2026-06-16
104	7	2	2026-06-16
105	8	2	2026-06-16
106	9	2	2026-06-16
107	10	2	2026-06-16
108	11	2	2026-06-16
109	12	2	2026-06-16
110	13	2	2026-06-16
111	14	2	2026-06-16
112	15	2	2026-06-16
113	16	2	2026-06-16
114	17	2	2026-06-16
115	18	2	2026-06-16
116	19	2	2026-06-16
117	20	2	2026-06-16
118	21	2	2026-06-16
119	22	2	2026-06-16
120	23	2	2026-06-16
121	24	2	2026-06-16
122	25	2	2026-06-16
123	26	2	2026-06-16
124	27	2	2026-06-16
125	28	2	2026-06-16
126	29	2	2026-06-16
127	30	2	2026-06-16
128	31	2	2026-06-16
129	32	2	2026-06-16
130	33	2	2026-06-16
131	34	2	2026-06-16
132	35	2	2026-06-16
133	36	2	2026-06-16
134	37	2	2026-06-16
135	38	2	2026-06-16
136	39	2	2026-06-16
137	40	2	2026-06-16
138	41	2	2026-06-16
139	42	2	2026-06-16
140	43	2	2026-06-16
141	44	2	2026-06-16
142	45	2	2026-06-16
143	46	2	2026-06-16
144	47	2	2026-06-16
145	48	2	2026-06-16
146	49	2	2026-06-16
147	50	2	2026-06-16
148	51	2	2026-06-16
149	52	2	2026-06-16
150	53	2	2026-06-16
\.


--
-- Data for Name: faculty; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.faculty (faculty_id, faculty_name) FROM stdin;
1	Faculty of Computing
2	Faculty of Business
\.


--
-- Data for Name: laboratory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.laboratory (lab_id, lab_name, building, capacity) FROM stdin;
\.


--
-- Data for Name: lecturer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.lecturer (person_id, first_name, last_name, gender, address, contact, employee_number, specialization, rank, phone_numbers) FROM stdin;
1	John	Kamali	Male	Kigali	(0788000001,john@ulk.ac.rw)	LEC001	Database Systems	Senior Lecturer	{0788000001}
2	Alice	Uwimana	Female	Kigali	(0788000002,alice@ulk.ac.rw)	LEC002	Software Engineering	Lecturer	{0788000002}
3	Eric	Bizimana	Male	Kigali	(0788000003,eric@ulk.ac.rw)	LEC003	Networks	Senior Lecturer	{0788000003}
\.


--
-- Data for Name: person; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.person (person_id, first_name, last_name, gender, address, contact) FROM stdin;
\.


--
-- Data for Name: research_project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.research_project (project_id, project_title, supervisor_id, metadata) FROM stdin;
1	AI in Education	1	{"year": 2026, "keywords": ["AI", "Education"]}
2	Database Optimization	2	{"year": 2026, "keywords": ["SQL", "Performance"]}
3	AI in Education	1	{"year": 2026, "keywords": ["AI", "Education"]}
4	Database Optimization	2	{"year": 2026, "keywords": ["SQL", "Performance"]}
\.


--
-- Data for Name: resource; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.resource (resource_id, resource_name, quantity, department_id) FROM stdin;
\.


--
-- Data for Name: student; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student (person_id, first_name, last_name, gender, address, contact, student_number, year_of_study, department_name) FROM stdin;
4	Student1	User1	Female	Kigali	(078901,student1@ulk.ac.rw)	STU001	2	Information Technology
5	Student2	User2	Male	Kigali	(078902,student2@ulk.ac.rw)	STU002	3	Software Engineering
6	Student3	User3	Female	Kigali	(078903,student3@ulk.ac.rw)	STU003	4	Information Technology
7	Student4	User4	Male	Kigali	(078904,student4@ulk.ac.rw)	STU004	1	Software Engineering
8	Student5	User5	Female	Kigali	(078905,student5@ulk.ac.rw)	STU005	2	Information Technology
9	Student6	User6	Male	Kigali	(078906,student6@ulk.ac.rw)	STU006	3	Software Engineering
10	Student7	User7	Female	Kigali	(078907,student7@ulk.ac.rw)	STU007	4	Information Technology
11	Student8	User8	Male	Kigali	(078908,student8@ulk.ac.rw)	STU008	1	Software Engineering
12	Student9	User9	Female	Kigali	(078909,student9@ulk.ac.rw)	STU009	2	Information Technology
13	Student10	User10	Male	Kigali	(0789010,student10@ulk.ac.rw)	STU010	3	Software Engineering
14	Student11	User11	Female	Kigali	(0789011,student11@ulk.ac.rw)	STU011	4	Information Technology
15	Student12	User12	Male	Kigali	(0789012,student12@ulk.ac.rw)	STU012	1	Software Engineering
16	Student13	User13	Female	Kigali	(0789013,student13@ulk.ac.rw)	STU013	2	Information Technology
17	Student14	User14	Male	Kigali	(0789014,student14@ulk.ac.rw)	STU014	3	Software Engineering
18	Student15	User15	Female	Kigali	(0789015,student15@ulk.ac.rw)	STU015	4	Information Technology
19	Student16	User16	Male	Kigali	(0789016,student16@ulk.ac.rw)	STU016	1	Software Engineering
20	Student17	User17	Female	Kigali	(0789017,student17@ulk.ac.rw)	STU017	2	Information Technology
21	Student18	User18	Male	Kigali	(0789018,student18@ulk.ac.rw)	STU018	3	Software Engineering
22	Student19	User19	Female	Kigali	(0789019,student19@ulk.ac.rw)	STU019	4	Information Technology
23	Student20	User20	Male	Kigali	(0789020,student20@ulk.ac.rw)	STU020	1	Software Engineering
24	Student21	User21	Female	Kigali	(0789021,student21@ulk.ac.rw)	STU021	2	Information Technology
25	Student22	User22	Male	Kigali	(0789022,student22@ulk.ac.rw)	STU022	3	Software Engineering
26	Student23	User23	Female	Kigali	(0789023,student23@ulk.ac.rw)	STU023	4	Information Technology
27	Student24	User24	Male	Kigali	(0789024,student24@ulk.ac.rw)	STU024	1	Software Engineering
28	Student25	User25	Female	Kigali	(0789025,student25@ulk.ac.rw)	STU025	2	Information Technology
29	Student26	User26	Male	Kigali	(0789026,student26@ulk.ac.rw)	STU026	3	Software Engineering
30	Student27	User27	Female	Kigali	(0789027,student27@ulk.ac.rw)	STU027	4	Information Technology
31	Student28	User28	Male	Kigali	(0789028,student28@ulk.ac.rw)	STU028	1	Software Engineering
32	Student29	User29	Female	Kigali	(0789029,student29@ulk.ac.rw)	STU029	2	Information Technology
33	Student30	User30	Male	Kigali	(0789030,student30@ulk.ac.rw)	STU030	3	Software Engineering
34	Student31	User31	Female	Kigali	(0789031,student31@ulk.ac.rw)	STU031	4	Information Technology
35	Student32	User32	Male	Kigali	(0789032,student32@ulk.ac.rw)	STU032	1	Software Engineering
36	Student33	User33	Female	Kigali	(0789033,student33@ulk.ac.rw)	STU033	2	Information Technology
37	Student34	User34	Male	Kigali	(0789034,student34@ulk.ac.rw)	STU034	3	Software Engineering
38	Student35	User35	Female	Kigali	(0789035,student35@ulk.ac.rw)	STU035	4	Information Technology
39	Student36	User36	Male	Kigali	(0789036,student36@ulk.ac.rw)	STU036	1	Software Engineering
40	Student37	User37	Female	Kigali	(0789037,student37@ulk.ac.rw)	STU037	2	Information Technology
41	Student38	User38	Male	Kigali	(0789038,student38@ulk.ac.rw)	STU038	3	Software Engineering
42	Student39	User39	Female	Kigali	(0789039,student39@ulk.ac.rw)	STU039	4	Information Technology
43	Student40	User40	Male	Kigali	(0789040,student40@ulk.ac.rw)	STU040	1	Software Engineering
44	Student41	User41	Female	Kigali	(0789041,student41@ulk.ac.rw)	STU041	2	Information Technology
45	Student42	User42	Male	Kigali	(0789042,student42@ulk.ac.rw)	STU042	3	Software Engineering
46	Student43	User43	Female	Kigali	(0789043,student43@ulk.ac.rw)	STU043	4	Information Technology
47	Student44	User44	Male	Kigali	(0789044,student44@ulk.ac.rw)	STU044	1	Software Engineering
48	Student45	User45	Female	Kigali	(0789045,student45@ulk.ac.rw)	STU045	2	Information Technology
49	Student46	User46	Male	Kigali	(0789046,student46@ulk.ac.rw)	STU046	3	Software Engineering
50	Student47	User47	Female	Kigali	(0789047,student47@ulk.ac.rw)	STU047	4	Information Technology
51	Student48	User48	Male	Kigali	(0789048,student48@ulk.ac.rw)	STU048	1	Software Engineering
52	Student49	User49	Female	Kigali	(0789049,student49@ulk.ac.rw)	STU049	2	Information Technology
53	Student50	User50	Male	Kigali	(0789050,student50@ulk.ac.rw)	STU050	3	Software Engineering
54	Student51	User51	Female	Kigali	(0789051,student51@ulk.ac.rw)	STU051	4	Information Technology
55	Student52	User52	Male	Kigali	(0789052,student52@ulk.ac.rw)	STU052	1	Software Engineering
56	Student53	User53	Female	Kigali	(0789053,student53@ulk.ac.rw)	STU053	2	Information Technology
57	Student54	User54	Male	Kigali	(0789054,student54@ulk.ac.rw)	STU054	3	Software Engineering
58	Student55	User55	Female	Kigali	(0789055,student55@ulk.ac.rw)	STU055	4	Information Technology
59	Student56	User56	Male	Kigali	(0789056,student56@ulk.ac.rw)	STU056	1	Software Engineering
60	Student57	User57	Female	Kigali	(0789057,student57@ulk.ac.rw)	STU057	2	Information Technology
61	Student58	User58	Male	Kigali	(0789058,student58@ulk.ac.rw)	STU058	3	Software Engineering
62	Student59	User59	Female	Kigali	(0789059,student59@ulk.ac.rw)	STU059	4	Information Technology
63	Student60	User60	Male	Kigali	(0789060,student60@ulk.ac.rw)	STU060	1	Software Engineering
64	Student61	User61	Female	Kigali	(0789061,student61@ulk.ac.rw)	STU061	2	Information Technology
65	Student62	User62	Male	Kigali	(0789062,student62@ulk.ac.rw)	STU062	3	Software Engineering
66	Student63	User63	Female	Kigali	(0789063,student63@ulk.ac.rw)	STU063	4	Information Technology
67	Student64	User64	Male	Kigali	(0789064,student64@ulk.ac.rw)	STU064	1	Software Engineering
68	Student65	User65	Female	Kigali	(0789065,student65@ulk.ac.rw)	STU065	2	Information Technology
69	Student66	User66	Male	Kigali	(0789066,student66@ulk.ac.rw)	STU066	3	Software Engineering
70	Student67	User67	Female	Kigali	(0789067,student67@ulk.ac.rw)	STU067	4	Information Technology
71	Student68	User68	Male	Kigali	(0789068,student68@ulk.ac.rw)	STU068	1	Software Engineering
72	Student69	User69	Female	Kigali	(0789069,student69@ulk.ac.rw)	STU069	2	Information Technology
73	Student70	User70	Male	Kigali	(0789070,student70@ulk.ac.rw)	STU070	3	Software Engineering
74	Student71	User71	Female	Kigali	(0789071,student71@ulk.ac.rw)	STU071	4	Information Technology
75	Student72	User72	Male	Kigali	(0789072,student72@ulk.ac.rw)	STU072	1	Software Engineering
76	Student73	User73	Female	Kigali	(0789073,student73@ulk.ac.rw)	STU073	2	Information Technology
77	Student74	User74	Male	Kigali	(0789074,student74@ulk.ac.rw)	STU074	3	Software Engineering
78	Student75	User75	Female	Kigali	(0789075,student75@ulk.ac.rw)	STU075	4	Information Technology
79	Student76	User76	Male	Kigali	(0789076,student76@ulk.ac.rw)	STU076	1	Software Engineering
80	Student77	User77	Female	Kigali	(0789077,student77@ulk.ac.rw)	STU077	2	Information Technology
81	Student78	User78	Male	Kigali	(0789078,student78@ulk.ac.rw)	STU078	3	Software Engineering
82	Student79	User79	Female	Kigali	(0789079,student79@ulk.ac.rw)	STU079	4	Information Technology
83	Student80	User80	Male	Kigali	(0789080,student80@ulk.ac.rw)	STU080	1	Software Engineering
84	Student81	User81	Female	Kigali	(0789081,student81@ulk.ac.rw)	STU081	2	Information Technology
85	Student82	User82	Male	Kigali	(0789082,student82@ulk.ac.rw)	STU082	3	Software Engineering
86	Student83	User83	Female	Kigali	(0789083,student83@ulk.ac.rw)	STU083	4	Information Technology
87	Student84	User84	Male	Kigali	(0789084,student84@ulk.ac.rw)	STU084	1	Software Engineering
88	Student85	User85	Female	Kigali	(0789085,student85@ulk.ac.rw)	STU085	2	Information Technology
89	Student86	User86	Male	Kigali	(0789086,student86@ulk.ac.rw)	STU086	3	Software Engineering
90	Student87	User87	Female	Kigali	(0789087,student87@ulk.ac.rw)	STU087	4	Information Technology
91	Student88	User88	Male	Kigali	(0789088,student88@ulk.ac.rw)	STU088	1	Software Engineering
92	Student89	User89	Female	Kigali	(0789089,student89@ulk.ac.rw)	STU089	2	Information Technology
93	Student90	User90	Male	Kigali	(0789090,student90@ulk.ac.rw)	STU090	3	Software Engineering
94	Student91	User91	Female	Kigali	(0789091,student91@ulk.ac.rw)	STU091	4	Information Technology
95	Student92	User92	Male	Kigali	(0789092,student92@ulk.ac.rw)	STU092	1	Software Engineering
96	Student93	User93	Female	Kigali	(0789093,student93@ulk.ac.rw)	STU093	2	Information Technology
97	Student94	User94	Male	Kigali	(0789094,student94@ulk.ac.rw)	STU094	3	Software Engineering
98	Student95	User95	Female	Kigali	(0789095,student95@ulk.ac.rw)	STU095	4	Information Technology
99	Student96	User96	Male	Kigali	(0789096,student96@ulk.ac.rw)	STU096	1	Software Engineering
100	Student97	User97	Female	Kigali	(0789097,student97@ulk.ac.rw)	STU097	2	Information Technology
101	Student98	User98	Male	Kigali	(0789098,student98@ulk.ac.rw)	STU098	3	Software Engineering
102	Student99	User99	Female	Kigali	(0789099,student99@ulk.ac.rw)	STU099	4	Information Technology
103	Student100	User100	Male	Kigali	(07890100,student100@ulk.ac.rw)	STU100	1	Software Engineering
\.


--
-- Name: academic_event_event_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.academic_event_event_id_seq', 6, true);


--
-- Name: attendance_attendance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.attendance_attendance_id_seq', 150, true);


--
-- Name: classroom_classroom_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.classroom_classroom_id_seq', 1, false);


--
-- Name: course_course_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.course_course_id_seq', 5, true);


--
-- Name: department_department_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.department_department_id_seq', 4, true);


--
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.enrollment_enrollment_id_seq', 150, true);


--
-- Name: faculty_faculty_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.faculty_faculty_id_seq', 2, true);


--
-- Name: laboratory_lab_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.laboratory_lab_id_seq', 1, false);


--
-- Name: person_person_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.person_person_id_seq', 103, true);


--
-- Name: research_project_project_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.research_project_project_id_seq', 4, true);


--
-- Name: resource_resource_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.resource_resource_id_seq', 1, false);


--
-- Name: academic_event academic_event_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_event
    ADD CONSTRAINT academic_event_pkey PRIMARY KEY (event_id);


--
-- Name: attendance attendance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_pkey PRIMARY KEY (attendance_id);


--
-- Name: classroom classroom_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classroom
    ADD CONSTRAINT classroom_pkey PRIMARY KEY (classroom_id);


--
-- Name: course course_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course
    ADD CONSTRAINT course_pkey PRIMARY KEY (course_id);


--
-- Name: department department_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT department_pkey PRIMARY KEY (department_id);


--
-- Name: enrollment enrollment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollment
    ADD CONSTRAINT enrollment_pkey PRIMARY KEY (enrollment_id);


--
-- Name: faculty faculty_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculty
    ADD CONSTRAINT faculty_pkey PRIMARY KEY (faculty_id);


--
-- Name: laboratory laboratory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratory
    ADD CONSTRAINT laboratory_pkey PRIMARY KEY (lab_id);


--
-- Name: person person_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.person
    ADD CONSTRAINT person_pkey PRIMARY KEY (person_id);


--
-- Name: research_project research_project_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_project
    ADD CONSTRAINT research_project_pkey PRIMARY KEY (project_id);


--
-- Name: resource resource_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resource
    ADD CONSTRAINT resource_pkey PRIMARY KEY (resource_id);


--
-- Name: idx_enrollment_student; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_enrollment_student ON public.enrollment USING btree (student_id);


--
-- Name: course course_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course
    ADD CONSTRAINT course_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.department(department_id);


--
-- Name: department department_faculty_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT department_faculty_id_fkey FOREIGN KEY (faculty_id) REFERENCES public.faculty(faculty_id);


--
-- Name: enrollment enrollment_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollment
    ADD CONSTRAINT enrollment_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.course(course_id);


--
-- Name: resource resource_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resource
    ADD CONSTRAINT resource_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.department(department_id);


--
-- PostgreSQL database dump complete
--

\unrestrict m9hmfpMyUQNyn7MjUecUzU2vJGcDrEjtUJpzA7uVgeuJz8CiIC4QLdifk8thkTd

