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

--
-- Data for Name: elements; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.elements (atomic_number, symbol, name) FROM stdin;
1	H	Hydrogen
2	He	Helium
3	Li	Lithium
4	Be	Beryllium
5	B	Boron
6	C	Carbon
7	N	Nitrogen
8	O	Oxygen
9	F	Fluorine
10	Ne	Neon
\.


--
-- Data for Name: types; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.types (type_id, type) FROM stdin;
1	metal
2	metalloid
3	nonmetal
\.


--
-- Data for Name: properties; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.properties (atomic_number, atomic_mass, melting_point_celsius, boiling_point_celsius, type_id) FROM stdin;
3	6.94	180.54	1342	1
4	9.0122	1287	2470	1
5	10.81	2075	4000	2
1	1.008	-259.1	-252.9	3
2	4.0026	-272.2	-269	3
6	12.011	3550	4027	3
7	14.007	-210.1	-195.8	3
8	15.999	-218	-183	3
9	18.998	-220	-188.1	3
10	20.18	-248.6	-246.1	3
\.


--
-- Name: types_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.types_type_id_seq', 3, true);


--
-- PostgreSQL database dump complete
--

