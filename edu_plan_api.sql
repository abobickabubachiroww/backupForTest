--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4 (Debian 17.4-1.pgdg120+2)
-- Dumped by pg_dump version 17.4

-- Started on 2026-04-01 15:22:19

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 237 (class 1259 OID 16598)
-- Name: activity_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.activity_types (
    id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.activity_types OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 16597)
-- Name: activity_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.activity_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.activity_types_id_seq OWNER TO postgres;

--
-- TOC entry 3560 (class 0 OID 0)
-- Dependencies: 236
-- Name: activity_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.activity_types_id_seq OWNED BY public.activity_types.id;


--
-- TOC entry 217 (class 1259 OID 16385)
-- Name: alembic_version; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alembic_version (
    version_num character varying(32) NOT NULL
);


ALTER TABLE public.alembic_version OWNER TO postgres;

--
-- TOC entry 249 (class 1259 OID 16775)
-- Name: calendar_plan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.calendar_plan (
    id bigint NOT NULL,
    educational_plan_id bigint NOT NULL,
    data json NOT NULL,
    file_path text,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.calendar_plan OWNER TO postgres;

--
-- TOC entry 248 (class 1259 OID 16774)
-- Name: calendar_plan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.calendar_plan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.calendar_plan_id_seq OWNER TO postgres;

--
-- TOC entry 3561 (class 0 OID 0)
-- Dependencies: 248
-- Name: calendar_plan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.calendar_plan_id_seq OWNED BY public.calendar_plan.id;


--
-- TOC entry 219 (class 1259 OID 16400)
-- Name: competencies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.competencies (
    id integer NOT NULL,
    name character varying(30) NOT NULL,
    code character varying(10) NOT NULL,
    competency_group_id integer NOT NULL,
    description character varying(255) NOT NULL
);


ALTER TABLE public.competencies OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 16399)
-- Name: competencies_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.competencies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.competencies_id_seq OWNER TO postgres;

--
-- TOC entry 3562 (class 0 OID 0)
-- Dependencies: 218
-- Name: competencies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.competencies_id_seq OWNED BY public.competencies.id;


--
-- TOC entry 243 (class 1259 OID 16641)
-- Name: competency_groups; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.competency_groups (
    id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.competency_groups OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 16640)
-- Name: competency_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.competency_groups_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.competency_groups_id_seq OWNER TO postgres;

--
-- TOC entry 3563 (class 0 OID 0)
-- Dependencies: 242
-- Name: competency_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.competency_groups_id_seq OWNED BY public.competency_groups.id;


--
-- TOC entry 227 (class 1259 OID 16506)
-- Name: control_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.control_types (
    id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.control_types OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16505)
-- Name: control_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.control_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.control_types_id_seq OWNER TO postgres;

--
-- TOC entry 3564 (class 0 OID 0)
-- Dependencies: 226
-- Name: control_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.control_types_id_seq OWNED BY public.control_types.id;


--
-- TOC entry 221 (class 1259 OID 16407)
-- Name: departments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.departments (
    id integer NOT NULL,
    name character varying(50) NOT NULL,
    short_name character varying(10) NOT NULL
);


ALTER TABLE public.departments OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16406)
-- Name: departments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.departments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.departments_id_seq OWNER TO postgres;

--
-- TOC entry 3565 (class 0 OID 0)
-- Dependencies: 220
-- Name: departments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.departments_id_seq OWNED BY public.departments.id;


--
-- TOC entry 247 (class 1259 OID 16683)
-- Name: direction_map_cors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.direction_map_cors (
    id integer NOT NULL,
    direction_id integer NOT NULL,
    map_core_id integer NOT NULL
);


ALTER TABLE public.direction_map_cors OWNER TO postgres;

--
-- TOC entry 246 (class 1259 OID 16682)
-- Name: direction_map_cors_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.direction_map_cors_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.direction_map_cors_id_seq OWNER TO postgres;

--
-- TOC entry 3566 (class 0 OID 0)
-- Dependencies: 246
-- Name: direction_map_cors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.direction_map_cors_id_seq OWNED BY public.direction_map_cors.id;


--
-- TOC entry 233 (class 1259 OID 16538)
-- Name: directions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directions (
    id integer NOT NULL,
    name character varying(50) NOT NULL,
    educational_level_id integer NOT NULL,
    educational_form_id integer NOT NULL,
    semester_count integer NOT NULL
);


ALTER TABLE public.directions OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 16537)
-- Name: directions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.directions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.directions_id_seq OWNER TO postgres;

--
-- TOC entry 3567 (class 0 OID 0)
-- Dependencies: 232
-- Name: directions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.directions_id_seq OWNED BY public.directions.id;


--
-- TOC entry 241 (class 1259 OID 16619)
-- Name: discipline_block_activity_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.discipline_block_activity_types (
    id integer NOT NULL,
    discipline_block_id integer NOT NULL,
    activity_type_id integer NOT NULL
);


ALTER TABLE public.discipline_block_activity_types OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 16618)
-- Name: discipline_block_activity_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.discipline_block_activity_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.discipline_block_activity_types_id_seq OWNER TO postgres;

--
-- TOC entry 3568 (class 0 OID 0)
-- Dependencies: 240
-- Name: discipline_block_activity_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.discipline_block_activity_types_id_seq OWNED BY public.discipline_block_activity_types.id;


--
-- TOC entry 245 (class 1259 OID 16662)
-- Name: discipline_block_competencies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.discipline_block_competencies (
    id integer NOT NULL,
    discipline_block_id integer NOT NULL,
    competency_id integer NOT NULL
);


ALTER TABLE public.discipline_block_competencies OWNER TO postgres;

--
-- TOC entry 244 (class 1259 OID 16661)
-- Name: discipline_block_competencies_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.discipline_block_competencies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.discipline_block_competencies_id_seq OWNER TO postgres;

--
-- TOC entry 3569 (class 0 OID 0)
-- Dependencies: 244
-- Name: discipline_block_competencies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.discipline_block_competencies_id_seq OWNED BY public.discipline_block_competencies.id;


--
-- TOC entry 225 (class 1259 OID 16437)
-- Name: discipline_blocks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.discipline_blocks (
    id integer NOT NULL,
    discipline_id integer NOT NULL,
    credit_units integer NOT NULL,
    lecture_hours integer NOT NULL,
    practice_hours integer NOT NULL,
    lab_hours integer NOT NULL,
    semester_number integer NOT NULL,
    control_type_id integer NOT NULL,
    map_core_id integer NOT NULL
);


ALTER TABLE public.discipline_blocks OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16436)
-- Name: discipline_blocks_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.discipline_blocks_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.discipline_blocks_id_seq OWNER TO postgres;

--
-- TOC entry 3570 (class 0 OID 0)
-- Dependencies: 224
-- Name: discipline_blocks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.discipline_blocks_id_seq OWNED BY public.discipline_blocks.id;


--
-- TOC entry 223 (class 1259 OID 16416)
-- Name: disciplines; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.disciplines (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    short_name character varying(50) NOT NULL,
    department_id integer NOT NULL
);


ALTER TABLE public.disciplines OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16415)
-- Name: disciplines_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.disciplines_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.disciplines_id_seq OWNER TO postgres;

--
-- TOC entry 3571 (class 0 OID 0)
-- Dependencies: 222
-- Name: disciplines_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.disciplines_id_seq OWNED BY public.disciplines.id;


--
-- TOC entry 231 (class 1259 OID 16529)
-- Name: educational_forms; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.educational_forms (
    id integer NOT NULL,
    name character varying(20) NOT NULL
);


ALTER TABLE public.educational_forms OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 16528)
-- Name: educational_forms_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.educational_forms_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.educational_forms_id_seq OWNER TO postgres;

--
-- TOC entry 3572 (class 0 OID 0)
-- Dependencies: 230
-- Name: educational_forms_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.educational_forms_id_seq OWNED BY public.educational_forms.id;


--
-- TOC entry 229 (class 1259 OID 16520)
-- Name: educational_levels; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.educational_levels (
    id integer NOT NULL,
    name character varying(20) NOT NULL
);


ALTER TABLE public.educational_levels OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 16519)
-- Name: educational_levels_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.educational_levels_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.educational_levels_id_seq OWNER TO postgres;

--
-- TOC entry 3573 (class 0 OID 0)
-- Dependencies: 228
-- Name: educational_levels_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.educational_levels_id_seq OWNED BY public.educational_levels.id;


--
-- TOC entry 235 (class 1259 OID 16562)
-- Name: indicators; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.indicators (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    code character varying(10) NOT NULL,
    competency_id integer NOT NULL
);


ALTER TABLE public.indicators OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 16561)
-- Name: indicators_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.indicators_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.indicators_id_seq OWNER TO postgres;

--
-- TOC entry 3574 (class 0 OID 0)
-- Dependencies: 234
-- Name: indicators_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.indicators_id_seq OWNED BY public.indicators.id;


--
-- TOC entry 239 (class 1259 OID 16607)
-- Name: map_cors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.map_cors (
    id integer NOT NULL,
    name character varying(50) NOT NULL,
    semesters_count integer NOT NULL
);


ALTER TABLE public.map_cors OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 16606)
-- Name: map_cors_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.map_cors_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.map_cors_id_seq OWNER TO postgres;

--
-- TOC entry 3575 (class 0 OID 0)
-- Dependencies: 238
-- Name: map_cors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.map_cors_id_seq OWNED BY public.map_cors.id;


--
-- TOC entry 3298 (class 2604 OID 16601)
-- Name: activity_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.activity_types ALTER COLUMN id SET DEFAULT nextval('public.activity_types_id_seq'::regclass);


--
-- TOC entry 3304 (class 2604 OID 16778)
-- Name: calendar_plan id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.calendar_plan ALTER COLUMN id SET DEFAULT nextval('public.calendar_plan_id_seq'::regclass);


--
-- TOC entry 3289 (class 2604 OID 16403)
-- Name: competencies id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competencies ALTER COLUMN id SET DEFAULT nextval('public.competencies_id_seq'::regclass);


--
-- TOC entry 3301 (class 2604 OID 16644)
-- Name: competency_groups id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competency_groups ALTER COLUMN id SET DEFAULT nextval('public.competency_groups_id_seq'::regclass);


--
-- TOC entry 3293 (class 2604 OID 16509)
-- Name: control_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.control_types ALTER COLUMN id SET DEFAULT nextval('public.control_types_id_seq'::regclass);


--
-- TOC entry 3290 (class 2604 OID 16410)
-- Name: departments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments ALTER COLUMN id SET DEFAULT nextval('public.departments_id_seq'::regclass);


--
-- TOC entry 3303 (class 2604 OID 16686)
-- Name: direction_map_cors id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.direction_map_cors ALTER COLUMN id SET DEFAULT nextval('public.direction_map_cors_id_seq'::regclass);


--
-- TOC entry 3296 (class 2604 OID 16541)
-- Name: directions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directions ALTER COLUMN id SET DEFAULT nextval('public.directions_id_seq'::regclass);


--
-- TOC entry 3300 (class 2604 OID 16622)
-- Name: discipline_block_activity_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discipline_block_activity_types ALTER COLUMN id SET DEFAULT nextval('public.discipline_block_activity_types_id_seq'::regclass);


--
-- TOC entry 3302 (class 2604 OID 16665)
-- Name: discipline_block_competencies id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discipline_block_competencies ALTER COLUMN id SET DEFAULT nextval('public.discipline_block_competencies_id_seq'::regclass);


--
-- TOC entry 3292 (class 2604 OID 16440)
-- Name: discipline_blocks id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discipline_blocks ALTER COLUMN id SET DEFAULT nextval('public.discipline_blocks_id_seq'::regclass);


--
-- TOC entry 3291 (class 2604 OID 16419)
-- Name: disciplines id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disciplines ALTER COLUMN id SET DEFAULT nextval('public.disciplines_id_seq'::regclass);


--
-- TOC entry 3295 (class 2604 OID 16532)
-- Name: educational_forms id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.educational_forms ALTER COLUMN id SET DEFAULT nextval('public.educational_forms_id_seq'::regclass);


--
-- TOC entry 3294 (class 2604 OID 16523)
-- Name: educational_levels id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.educational_levels ALTER COLUMN id SET DEFAULT nextval('public.educational_levels_id_seq'::regclass);


--
-- TOC entry 3297 (class 2604 OID 16565)
-- Name: indicators id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.indicators ALTER COLUMN id SET DEFAULT nextval('public.indicators_id_seq'::regclass);


--
-- TOC entry 3299 (class 2604 OID 16610)
-- Name: map_cors id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.map_cors ALTER COLUMN id SET DEFAULT nextval('public.map_cors_id_seq'::regclass);


--
-- TOC entry 3542 (class 0 OID 16598)
-- Dependencies: 237
-- Data for Name: activity_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.activity_types (id, name) FROM stdin;
1	Лекция
2	Практика
3	Лабораторная
4	Самостоятельная работа
5	Курсовой проект
\.


--
-- TOC entry 3522 (class 0 OID 16385)
-- Dependencies: 217
-- Data for Name: alembic_version; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alembic_version (version_num) FROM stdin;
20251210_add_calendar_plan.py
\.


--
-- TOC entry 3554 (class 0 OID 16775)
-- Dependencies: 249
-- Data for Name: calendar_plan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.calendar_plan (id, educational_plan_id, data, file_path, created_at, updated_at) FROM stdin;
1	2	{"group": "ЦПИ-31", "title": "тест", "courses": [{"weeks": ["", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""], "course": 1}], "profile": "1", "reg_number": "1", "academic_year": "2020"}	\N	2026-03-18 23:37:51.445874+00	2026-03-18 23:40:20.302084+00
2	7	{"group": "1", "title": "1", "courses": [{"weeks": ["", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""], "course": 1}], "profile": "1", "reg_number": "1", "academic_year": "2026"}	\N	2026-03-18 23:41:31.009859+00	2026-03-18 23:41:31.009859+00
3	1	{"group": "ЦПИ-31а", "title": "Тест", "courses": [{"weeks": ["", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""], "course": 1}], "profile": "М", "reg_number": "2", "academic_year": "2024"}	\N	2026-03-18 23:43:13.701839+00	2026-03-18 23:43:13.701839+00
4	4	{"group": "ads", "title": "asd", "courses": [{"weeks": ["", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""], "course": 1}], "profile": "asd", "reg_number": "das", "academic_year": "asd"}	\N	2026-03-25 18:16:53.044544+00	2026-03-25 18:16:53.044544+00
5	6	{"group": "2", "title": "1", "courses": [{"weeks": ["", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""], "course": 1}], "profile": "3", "reg_number": "4", "academic_year": "1"}	\N	2026-03-25 18:46:07.280886+00	2026-03-25 18:46:07.280886+00
6	14	{"group": "цпи-31а", "title": "1", "courses": [{"weeks": ["", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""], "course": 1}], "profile": "м", "reg_number": "1", "academic_year": "2026"}	\N	2026-03-27 07:48:14.459146+00	2026-03-27 07:48:14.459146+00
\.


--
-- TOC entry 3524 (class 0 OID 16400)
-- Dependencies: 219
-- Data for Name: competencies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.competencies (id, name, code, competency_group_id, description) FROM stdin;
1	Командная работа	УК-3	1	Умение работать в команде и взаимодействовать с участниками проекта.
2	Коммуникация	УК-4	1	Деловое общение и презентация результатов работы.
3	Проектирование ПО	ПК-1	3	Проектирование архитектуры и компонентов программных систем.
4	Работа с БД	ПК-2	3	Проектирование схем БД и работа с SQL.
5	Тестирование ПО	ПК-3	3	Разработка тестов и обеспечение качества программного продукта.
6	1	1	1	1
7	2	2	1	2
8	3	3	1	3
9	5	5	2	5
10	625	2225	2	625
\.


--
-- TOC entry 3548 (class 0 OID 16641)
-- Dependencies: 243
-- Data for Name: competency_groups; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.competency_groups (id, name) FROM stdin;
1	УК
2	ОПК
3	ПК
\.


--
-- TOC entry 3532 (class 0 OID 16506)
-- Dependencies: 227
-- Data for Name: control_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.control_types (id, name) FROM stdin;
1	Зачёт
2	Экзамен
3	Дифф. зачёт
4	Курсовая работа
\.


--
-- TOC entry 3526 (class 0 OID 16407)
-- Dependencies: 221
-- Data for Name: departments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.departments (id, name, short_name) FROM stdin;
1	Кафедра ИТ	КИТ
2	Кафедра Математики	КМАТ
3	Кафедра Экономики	КЭК
\.


--
-- TOC entry 3552 (class 0 OID 16683)
-- Dependencies: 247
-- Data for Name: direction_map_cors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.direction_map_cors (id, direction_id, map_core_id) FROM stdin;
37	1	5
38	1	5
39	1	3
48	4	5
49	3	3
53	2	6
54	2	7
55	2	8
\.


--
-- TOC entry 3538 (class 0 OID 16538)
-- Dependencies: 233
-- Data for Name: directions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directions (id, name, educational_level_id, educational_form_id, semester_count) FROM stdin;
2	09.04.01 Информатика и вычислительная техника	2	1	4
3	test	1	1	8
4	123	1	1	8
5	1	1	1	8
6	1	1	1	8
7	1	2	1	1
1	Программная инженерия	1	1	8
10	Test subject	1	1	1
11	patch test direction	2	2	2
14	test	1	1	4
\.


--
-- TOC entry 3546 (class 0 OID 16619)
-- Dependencies: 241
-- Data for Name: discipline_block_activity_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.discipline_block_activity_types (id, discipline_block_id, activity_type_id) FROM stdin;
1	1	1
2	1	2
3	1	3
4	2	1
5	2	2
6	2	3
7	3	1
8	3	2
9	4	1
10	4	2
11	4	3
12	5	2
13	5	4
\.


--
-- TOC entry 3550 (class 0 OID 16662)
-- Dependencies: 245
-- Data for Name: discipline_block_competencies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.discipline_block_competencies (id, discipline_block_id, competency_id) FROM stdin;
4	2	3
5	3	3
8	5	5
9	5	2
36	4	3
38	2	4
41	2	1
\.


--
-- TOC entry 3530 (class 0 OID 16437)
-- Dependencies: 225
-- Data for Name: discipline_blocks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.discipline_blocks (id, discipline_id, credit_units, lecture_hours, practice_hours, lab_hours, semester_number, control_type_id, map_core_id) FROM stdin;
1	1	4	16	16	16	1	2	1
2	2	4	16	16	16	2	2	1
3	3	5	32	16	0	1	2	1
4	4	4	16	16	16	3	3	1
5	5	3	16	16	0	4	1	1
216	7	2	18	30	0	1	1	6
7	2	1	1	1	1	1	1	4
217	14	2	12	20	0	1	1	6
218	1	2	1	144	20	1	1	6
219	3	1	1	1	1	2	3	6
220	9	4	16	0	36	1	1	7
221	8	4	20	32	0	1	2	7
222	13	2	0	34	0	1	3	7
223	12	5	22	32	0	1	2	7
224	12	1	1	1	1	2	2	7
225	1	1	0	13413	112	3	2	7
226	10	3	14	28	0	1	1	8
227	11	5	22	32	0	1	2	8
196	12	1	1	1	1	1	2	5
197	12	1	1	1	1	1	4	5
198	3	1	1	1	1	2	3	5
199	8	1	1	1	1	2	1	5
200	2	1	1	1	1	1	2	3
201	8	1	1	1	1	2	1	3
202	3	1	1	1	1	3	3	3
203	14	1	1	1	1	4	4	3
69	12	5	22	32	0	1	2	2
70	13	2	0	34	0	1	3	2
71	7	2	18	30	0	1	1	2
72	8	4	20	32	0	1	2	2
73	9	4	16	0	36	1	1	2
74	10	3	14	28	0	1	1	2
75	11	5	22	32	0	1	2	2
76	14	2	12	20	0	1	1	2
\.


--
-- TOC entry 3528 (class 0 OID 16416)
-- Dependencies: 223
-- Data for Name: disciplines; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.disciplines (id, name, short_name, department_id) FROM stdin;
2	Базы данных	БД	1
3	Алгоритмы и структуры данных	АиСД	2
4	Проектирование ПО	ППО	1
5	Тестирование ПО	ТестПО	1
6	Golang		1
7	Б1.О.1.07 Философия	Философия	1
8	Б1.О.2.08 Интелектуальные системы и технологии	Интелектуальные системы и технологии	1
9	Б1.О.2.09 Инфокоммуникационные системы и сети	Инфокоммуникационные системы и сети	1
10	Б1.О.3.10 Web-технологии	Web-технологии	1
11	Б1.О.3.11 Технологии программирования	Технологии программирования	1
12	Б1.В.4.01 Системы управления базами данных	Системы управления базами данных	1
13	Б1.В.ДВ.2.01 Иностранный язык (по уровням)	Иностранный язык (по уровням)	1
14	Б1.В.1.07.03 Основы инновационной деятельности	Основы инновационной деятельности	1
1	Дисциплина с ошибкой тест	Дисциплина с ошибкой тест	1
\.


--
-- TOC entry 3536 (class 0 OID 16529)
-- Dependencies: 231
-- Data for Name: educational_forms; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.educational_forms (id, name) FROM stdin;
1	Очная
2	Заочная
3	Test EduForm
\.


--
-- TOC entry 3534 (class 0 OID 16520)
-- Dependencies: 229
-- Data for Name: educational_levels; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.educational_levels (id, name) FROM stdin;
1	Бакалавриат
2	Магистратура
\.


--
-- TOC entry 3540 (class 0 OID 16562)
-- Dependencies: 235
-- Data for Name: indicators; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.indicators (id, name, code, competency_id) FROM stdin;
1	Участвует в распределении задач	УК-3.1	1
2	Разрешает конфликты в команде	УК-3.2	1
3	Готовит презентации и отчёты	УК-4.1	2
4	Аргументирует технические решения	УК-4.2	2
5	Описывает архитектуру системы	ПК-1.1	3
6	Выбирает паттерны проектирования	ПК-1.2	3
7	Проектирует ER-диаграмму	ПК-2.1	4
8	Пишет запросы SQL	ПК-2.2	4
9	Пишет модульные тесты	ПК-3.1	5
10	Проводит анализ покрытия	ПК-3.2	5
\.


--
-- TOC entry 3544 (class 0 OID 16607)
-- Dependencies: 239
-- Data for Name: map_cors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.map_cors (id, name, semesters_count) FROM stdin;
1	ИТ-2025 (8 сем.)	8
2	ИТ-2025 (4 сем.)	4
3	ИЦС	8
4	ИЦС	8
5	ИЦС	8
6	ЯГТУ	4
7	Профгруппа	4
8	УГСН	4
\.


--
-- TOC entry 3576 (class 0 OID 0)
-- Dependencies: 236
-- Name: activity_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.activity_types_id_seq', 5, true);


--
-- TOC entry 3577 (class 0 OID 0)
-- Dependencies: 248
-- Name: calendar_plan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.calendar_plan_id_seq', 6, true);


--
-- TOC entry 3578 (class 0 OID 0)
-- Dependencies: 218
-- Name: competencies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.competencies_id_seq', 10, true);


--
-- TOC entry 3579 (class 0 OID 0)
-- Dependencies: 242
-- Name: competency_groups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.competency_groups_id_seq', 3, true);


--
-- TOC entry 3580 (class 0 OID 0)
-- Dependencies: 226
-- Name: control_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.control_types_id_seq', 4, true);


--
-- TOC entry 3581 (class 0 OID 0)
-- Dependencies: 220
-- Name: departments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.departments_id_seq', 3, true);


--
-- TOC entry 3582 (class 0 OID 0)
-- Dependencies: 246
-- Name: direction_map_cors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.direction_map_cors_id_seq', 55, true);


--
-- TOC entry 3583 (class 0 OID 0)
-- Dependencies: 232
-- Name: directions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.directions_id_seq', 15, true);


--
-- TOC entry 3584 (class 0 OID 0)
-- Dependencies: 240
-- Name: discipline_block_activity_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.discipline_block_activity_types_id_seq', 13, true);


--
-- TOC entry 3585 (class 0 OID 0)
-- Dependencies: 244
-- Name: discipline_block_competencies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.discipline_block_competencies_id_seq', 41, true);


--
-- TOC entry 3586 (class 0 OID 0)
-- Dependencies: 224
-- Name: discipline_blocks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.discipline_blocks_id_seq', 227, true);


--
-- TOC entry 3587 (class 0 OID 0)
-- Dependencies: 222
-- Name: disciplines_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.disciplines_id_seq', 14, true);


--
-- TOC entry 3588 (class 0 OID 0)
-- Dependencies: 230
-- Name: educational_forms_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.educational_forms_id_seq', 3, true);


--
-- TOC entry 3589 (class 0 OID 0)
-- Dependencies: 228
-- Name: educational_levels_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.educational_levels_id_seq', 21, true);


--
-- TOC entry 3590 (class 0 OID 0)
-- Dependencies: 234
-- Name: indicators_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.indicators_id_seq', 10, true);


--
-- TOC entry 3591 (class 0 OID 0)
-- Dependencies: 238
-- Name: map_cors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.map_cors_id_seq', 8, true);


--
-- TOC entry 3346 (class 2606 OID 16605)
-- Name: activity_types activity_types_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.activity_types
    ADD CONSTRAINT activity_types_name_key UNIQUE (name);


--
-- TOC entry 3348 (class 2606 OID 16603)
-- Name: activity_types activity_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.activity_types
    ADD CONSTRAINT activity_types_pkey PRIMARY KEY (id);


--
-- TOC entry 3308 (class 2606 OID 16389)
-- Name: alembic_version alembic_version_pkc; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alembic_version
    ADD CONSTRAINT alembic_version_pkc PRIMARY KEY (version_num);


--
-- TOC entry 3362 (class 2606 OID 16784)
-- Name: calendar_plan calendar_plan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.calendar_plan
    ADD CONSTRAINT calendar_plan_pkey PRIMARY KEY (id);


--
-- TOC entry 3310 (class 2606 OID 16679)
-- Name: competencies competencies_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competencies
    ADD CONSTRAINT competencies_code_key UNIQUE (code);


--
-- TOC entry 3312 (class 2606 OID 16405)
-- Name: competencies competencies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competencies
    ADD CONSTRAINT competencies_pkey PRIMARY KEY (id);


--
-- TOC entry 3354 (class 2606 OID 16648)
-- Name: competency_groups competency_groups_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competency_groups
    ADD CONSTRAINT competency_groups_name_key UNIQUE (name);


--
-- TOC entry 3356 (class 2606 OID 16646)
-- Name: competency_groups competency_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competency_groups
    ADD CONSTRAINT competency_groups_pkey PRIMARY KEY (id);


--
-- TOC entry 3328 (class 2606 OID 16513)
-- Name: control_types control_types_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.control_types
    ADD CONSTRAINT control_types_name_key UNIQUE (name);


--
-- TOC entry 3330 (class 2606 OID 16511)
-- Name: control_types control_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.control_types
    ADD CONSTRAINT control_types_pkey PRIMARY KEY (id);


--
-- TOC entry 3314 (class 2606 OID 16414)
-- Name: departments departments_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_name_key UNIQUE (name);


--
-- TOC entry 3316 (class 2606 OID 16412)
-- Name: departments departments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_pkey PRIMARY KEY (id);


--
-- TOC entry 3318 (class 2606 OID 16705)
-- Name: departments departments_short_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_short_name_key UNIQUE (short_name);


--
-- TOC entry 3360 (class 2606 OID 16688)
-- Name: direction_map_cors direction_map_cors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.direction_map_cors
    ADD CONSTRAINT direction_map_cors_pkey PRIMARY KEY (id);


--
-- TOC entry 3340 (class 2606 OID 16543)
-- Name: directions directions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directions
    ADD CONSTRAINT directions_pkey PRIMARY KEY (id);


--
-- TOC entry 3352 (class 2606 OID 16624)
-- Name: discipline_block_activity_types discipline_block_activity_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discipline_block_activity_types
    ADD CONSTRAINT discipline_block_activity_types_pkey PRIMARY KEY (id);


--
-- TOC entry 3358 (class 2606 OID 16667)
-- Name: discipline_block_competencies discipline_block_competencies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discipline_block_competencies
    ADD CONSTRAINT discipline_block_competencies_pkey PRIMARY KEY (id);


--
-- TOC entry 3326 (class 2606 OID 16442)
-- Name: discipline_blocks discipline_blocks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discipline_blocks
    ADD CONSTRAINT discipline_blocks_pkey PRIMARY KEY (id);


--
-- TOC entry 3320 (class 2606 OID 16423)
-- Name: disciplines disciplines_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disciplines
    ADD CONSTRAINT disciplines_name_key UNIQUE (name);


--
-- TOC entry 3322 (class 2606 OID 16421)
-- Name: disciplines disciplines_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disciplines
    ADD CONSTRAINT disciplines_pkey PRIMARY KEY (id);


--
-- TOC entry 3324 (class 2606 OID 16504)
-- Name: disciplines disciplines_short_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disciplines
    ADD CONSTRAINT disciplines_short_name_key UNIQUE (short_name);


--
-- TOC entry 3336 (class 2606 OID 16536)
-- Name: educational_forms educational_forms_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.educational_forms
    ADD CONSTRAINT educational_forms_name_key UNIQUE (name);


--
-- TOC entry 3338 (class 2606 OID 16534)
-- Name: educational_forms educational_forms_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.educational_forms
    ADD CONSTRAINT educational_forms_pkey PRIMARY KEY (id);


--
-- TOC entry 3332 (class 2606 OID 16527)
-- Name: educational_levels educational_levels_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.educational_levels
    ADD CONSTRAINT educational_levels_name_key UNIQUE (name);


--
-- TOC entry 3334 (class 2606 OID 16525)
-- Name: educational_levels educational_levels_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.educational_levels
    ADD CONSTRAINT educational_levels_pkey PRIMARY KEY (id);


--
-- TOC entry 3342 (class 2606 OID 16681)
-- Name: indicators indicators_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.indicators
    ADD CONSTRAINT indicators_code_key UNIQUE (code);


--
-- TOC entry 3344 (class 2606 OID 16567)
-- Name: indicators indicators_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.indicators
    ADD CONSTRAINT indicators_pkey PRIMARY KEY (id);


--
-- TOC entry 3350 (class 2606 OID 16612)
-- Name: map_cors map_cors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.map_cors
    ADD CONSTRAINT map_cors_pkey PRIMARY KEY (id);


--
-- TOC entry 3363 (class 2606 OID 16649)
-- Name: competencies competencies_competency_group_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competencies
    ADD CONSTRAINT competencies_competency_group_id_fkey FOREIGN KEY (competency_group_id) REFERENCES public.competency_groups(id);


--
-- TOC entry 3375 (class 2606 OID 16689)
-- Name: direction_map_cors direction_map_cors_direction_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.direction_map_cors
    ADD CONSTRAINT direction_map_cors_direction_id_fkey FOREIGN KEY (direction_id) REFERENCES public.directions(id);


--
-- TOC entry 3376 (class 2606 OID 16694)
-- Name: direction_map_cors direction_map_cors_map_core_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.direction_map_cors
    ADD CONSTRAINT direction_map_cors_map_core_id_fkey FOREIGN KEY (map_core_id) REFERENCES public.map_cors(id);


--
-- TOC entry 3368 (class 2606 OID 16546)
-- Name: directions directions_educational_form_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directions
    ADD CONSTRAINT directions_educational_form_id_fkey FOREIGN KEY (educational_form_id) REFERENCES public.educational_forms(id);


--
-- TOC entry 3369 (class 2606 OID 16551)
-- Name: directions directions_educational_level_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directions
    ADD CONSTRAINT directions_educational_level_id_fkey FOREIGN KEY (educational_level_id) REFERENCES public.educational_levels(id);


--
-- TOC entry 3371 (class 2606 OID 16625)
-- Name: discipline_block_activity_types discipline_block_activity_types_activity_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discipline_block_activity_types
    ADD CONSTRAINT discipline_block_activity_types_activity_type_id_fkey FOREIGN KEY (activity_type_id) REFERENCES public.activity_types(id);


--
-- TOC entry 3372 (class 2606 OID 16630)
-- Name: discipline_block_activity_types discipline_block_activity_types_discipline_block_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discipline_block_activity_types
    ADD CONSTRAINT discipline_block_activity_types_discipline_block_id_fkey FOREIGN KEY (discipline_block_id) REFERENCES public.discipline_blocks(id);


--
-- TOC entry 3373 (class 2606 OID 16668)
-- Name: discipline_block_competencies discipline_block_competencies_competency_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discipline_block_competencies
    ADD CONSTRAINT discipline_block_competencies_competency_id_fkey FOREIGN KEY (competency_id) REFERENCES public.competencies(id);


--
-- TOC entry 3374 (class 2606 OID 16673)
-- Name: discipline_block_competencies discipline_block_competencies_discipline_block_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discipline_block_competencies
    ADD CONSTRAINT discipline_block_competencies_discipline_block_id_fkey FOREIGN KEY (discipline_block_id) REFERENCES public.discipline_blocks(id);


--
-- TOC entry 3365 (class 2606 OID 16514)
-- Name: discipline_blocks discipline_blocks_control_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discipline_blocks
    ADD CONSTRAINT discipline_blocks_control_type_id_fkey FOREIGN KEY (control_type_id) REFERENCES public.control_types(id);


--
-- TOC entry 3366 (class 2606 OID 16453)
-- Name: discipline_blocks discipline_blocks_discipline_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discipline_blocks
    ADD CONSTRAINT discipline_blocks_discipline_id_fkey FOREIGN KEY (discipline_id) REFERENCES public.disciplines(id);


--
-- TOC entry 3367 (class 2606 OID 16635)
-- Name: discipline_blocks discipline_blocks_map_core_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discipline_blocks
    ADD CONSTRAINT discipline_blocks_map_core_id_fkey FOREIGN KEY (map_core_id) REFERENCES public.map_cors(id);


--
-- TOC entry 3364 (class 2606 OID 16699)
-- Name: disciplines disciplines_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disciplines
    ADD CONSTRAINT disciplines_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id);


--
-- TOC entry 3370 (class 2606 OID 16656)
-- Name: indicators indicators_competency_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.indicators
    ADD CONSTRAINT indicators_competency_id_fkey FOREIGN KEY (competency_id) REFERENCES public.competencies(id);


-- Completed on 2026-04-01 15:22:19

--
-- PostgreSQL database dump complete
--

