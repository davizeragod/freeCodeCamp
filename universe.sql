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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL,
    planet_quantity integer,
    isvisible boolean,
    distance_in_light_years integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(255) NOT NULL,
    color character varying(50),
    hasbeenvisited boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: nasa_missions; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.nasa_missions (
    nasa_missions_id integer NOT NULL,
    name character varying(50) NOT NULL,
    istripulated boolean
);


ALTER TABLE public.nasa_missions OWNER TO freecodecamp;

--
-- Name: nasa_missions_mission_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.nasa_missions_mission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.nasa_missions_mission_id_seq OWNER TO freecodecamp;

--
-- Name: nasa_missions_mission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.nasa_missions_mission_id_seq OWNED BY public.nasa_missions.nasa_missions_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    islivable boolean,
    light_years_from_earth numeric,
    moon_quantity integer,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(255) NOT NULL,
    isthesun boolean,
    galaxy_id integer,
    distance_in_light_years integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: nasa_missions nasa_missions_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nasa_missions ALTER COLUMN nasa_missions_id SET DEFAULT nextval('public.nasa_missions_mission_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'galaxy1', 2, true, 5);
INSERT INTO public.galaxy VALUES (2, 'galaxy2', 4, true, 10);
INSERT INTO public.galaxy VALUES (3, 'galaxy3', 6, true, 15);
INSERT INTO public.galaxy VALUES (4, 'galaxy4', 8, true, 20);
INSERT INTO public.galaxy VALUES (5, 'galaxy5', 10, true, 25);
INSERT INTO public.galaxy VALUES (6, 'galaxy6', 12, true, 30);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (21, 'moon 1', 'white', true, 13);
INSERT INTO public.moon VALUES (22, 'moon 2', 'white', false, 13);
INSERT INTO public.moon VALUES (23, 'moon 3', 'white', false, 14);
INSERT INTO public.moon VALUES (24, 'moon 4', 'white', false, 15);
INSERT INTO public.moon VALUES (25, 'moon 5', 'white', false, 16);
INSERT INTO public.moon VALUES (26, 'moon 6', 'white', false, 17);
INSERT INTO public.moon VALUES (27, 'moon 7', 'white', false, 18);
INSERT INTO public.moon VALUES (28, 'moon 8', 'white', false, 19);
INSERT INTO public.moon VALUES (29, 'moon 9', 'white', false, 20);
INSERT INTO public.moon VALUES (30, 'moon 10', 'white', false, 21);
INSERT INTO public.moon VALUES (31, 'moon 11', 'white', false, 22);
INSERT INTO public.moon VALUES (32, 'moon 12', 'white', false, 23);
INSERT INTO public.moon VALUES (33, 'moon 13', 'white', false, 24);
INSERT INTO public.moon VALUES (34, 'moon 14', 'white', false, 24);
INSERT INTO public.moon VALUES (35, 'moon 15', 'white', false, 24);
INSERT INTO public.moon VALUES (36, 'moon 16', 'white', false, 24);
INSERT INTO public.moon VALUES (37, 'moon 17', 'white', false, 24);
INSERT INTO public.moon VALUES (38, 'moon 18', 'white', false, 24);
INSERT INTO public.moon VALUES (39, 'moon 19', 'white', false, 24);
INSERT INTO public.moon VALUES (40, 'moon 20', 'white', false, 24);


--
-- Data for Name: nasa_missions; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.nasa_missions VALUES (1, 'Apollo 11', true);
INSERT INTO public.nasa_missions VALUES (2, 'Apollo 12', true);
INSERT INTO public.nasa_missions VALUES (3, 'Apollo 13', true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (13, 'planet 1', 'pretty cool planet', true, 50, 2, 7);
INSERT INTO public.planet VALUES (14, 'planet 2', 'pretty cool planet', true, 150, 2, 7);
INSERT INTO public.planet VALUES (15, 'planet 3', 'pretty cool planet', true, 250, 2, 8);
INSERT INTO public.planet VALUES (16, 'planet 4', 'pretty cool planet', true, 350, 2, 8);
INSERT INTO public.planet VALUES (17, 'planet 5', 'pretty cool planet', true, 450, 2, 9);
INSERT INTO public.planet VALUES (18, 'planet 6', 'pretty cool planet', true, 550, 2, 9);
INSERT INTO public.planet VALUES (19, 'planet 7', 'pretty cool planet', true, 650, 2, 10);
INSERT INTO public.planet VALUES (20, 'planet 8', 'pretty cool planet', true, 750, 2, 10);
INSERT INTO public.planet VALUES (21, 'planet 9', 'pretty cool planet', true, 850, 2, 11);
INSERT INTO public.planet VALUES (22, 'planet 10', 'pretty cool planet', true, 950, 2, 11);
INSERT INTO public.planet VALUES (23, 'planet 11', 'pretty cool planet', true, 1050, 2, 12);
INSERT INTO public.planet VALUES (24, 'planet 12', 'pretty cool planet', true, 1150, 2, 12);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (7, 'star 1', true, 1, 5);
INSERT INTO public.star VALUES (8, 'star 2', false, 2, 10);
INSERT INTO public.star VALUES (9, 'star 3', false, 3, 15);
INSERT INTO public.star VALUES (10, 'star 4', false, 4, 20);
INSERT INTO public.star VALUES (11, 'star 5', false, 5, 25);
INSERT INTO public.star VALUES (12, 'star 6', false, 6, 30);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 40, true);


--
-- Name: nasa_missions_mission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.nasa_missions_mission_id_seq', 3, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 24, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 12, true);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: nasa_missions nasa_missions_nasa_missions_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nasa_missions
    ADD CONSTRAINT nasa_missions_nasa_missions_id_key UNIQUE (nasa_missions_id);


--
-- Name: nasa_missions nasa_missions_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nasa_missions
    ADD CONSTRAINT nasa_missions_pkey PRIMARY KEY (nasa_missions_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

