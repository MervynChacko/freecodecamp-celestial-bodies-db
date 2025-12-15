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
    name character varying(50) NOT NULL,
    discovered_year integer,
    galaxy_type text,
    supercluster_id integer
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
    name character varying(50) NOT NULL,
    discovered_year integer,
    size numeric(5,2),
    moon_of character varying(30),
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    discovered_year integer,
    is_rogue boolean,
    planet_type character varying(30),
    size numeric(5,2),
    moon_count integer,
    alias text,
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
    name character varying(50) NOT NULL,
    discovered_year integer,
    star_type character varying(50),
    size numeric(6,2),
    has_satellite boolean,
    satellite_planet_count integer,
    galaxy_id integer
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
-- Name: supercluster; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.supercluster (
    supercluster_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.supercluster OWNER TO freecodecamp;

--
-- Name: supercluster_supercluster_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.supercluster_supercluster_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.supercluster_supercluster_id_seq OWNER TO freecodecamp;

--
-- Name: supercluster_supercluster_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.supercluster_supercluster_id_seq OWNED BY public.supercluster.supercluster_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: supercluster supercluster_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.supercluster ALTER COLUMN supercluster_id SET DEFAULT nextval('public.supercluster_supercluster_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', -5000, 'Barred Spiral', 1);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 964, 'Spiral', 1);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 1654, 'Spiral', 2);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 1773, 'Spiral', 2);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 1781, 'Elliptical', 3);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 1781, 'Spiral', 3);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', -200, 1.00, 'Earth', 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 1877, 0.20, 'Mars', 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 1877, 0.10, 'Mars', 2);
INSERT INTO public.moon VALUES (4, 'Io', 1610, 1.10, 'Jupiter', 3);
INSERT INTO public.moon VALUES (5, 'Europa', 1610, 0.90, 'Jupiter', 3);
INSERT INTO public.moon VALUES (6, 'Ganymede', 1610, 1.50, 'Jupiter', 3);
INSERT INTO public.moon VALUES (7, 'Callisto', 1610, 1.40, 'Jupiter', 3);
INSERT INTO public.moon VALUES (8, 'Titan', 1655, 1.48, 'Saturn', 7);
INSERT INTO public.moon VALUES (9, 'Enceladus', 1789, 0.14, 'Saturn', 7);
INSERT INTO public.moon VALUES (10, 'Mimas', 1789, 0.11, 'Saturn', 7);
INSERT INTO public.moon VALUES (11, 'Triton', 1846, 0.78, 'Neptune', 9);
INSERT INTO public.moon VALUES (12, 'Charon', 1978, 0.50, 'Pluto (Dwarf)', 3);
INSERT INTO public.moon VALUES (13, 'Titania', 1787, 0.45, 'Uranus', 8);
INSERT INTO public.moon VALUES (14, 'Oberon', 1787, 0.44, 'Uranus', 8);
INSERT INTO public.moon VALUES (15, 'Miranda', 1948, 0.13, 'Uranus', 8);
INSERT INTO public.moon VALUES (16, 'Ariel', 1851, 0.33, 'Uranus', 8);
INSERT INTO public.moon VALUES (17, 'Umbriel', 1851, 0.32, 'Uranus', 8);
INSERT INTO public.moon VALUES (18, 'Rhea', 1672, 0.45, 'Saturn', 7);
INSERT INTO public.moon VALUES (19, 'Dione', 1684, 0.31, 'Saturn', 7);
INSERT INTO public.moon VALUES (20, 'Tethys', 1684, 0.30, 'Saturn', 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', -200, false, 'Terrestrial', 1.00, 1, 'Blue Marble', 1);
INSERT INTO public.planet VALUES (2, 'Mars', 1610, false, 'Terrestrial', 0.53, 2, 'Red Planet', 1);
INSERT INTO public.planet VALUES (3, 'Jupiter', 1610, false, 'Gas Giant', 11.20, 79, 'Jove', 1);
INSERT INTO public.planet VALUES (4, 'Proxima Centauri b', 2016, false, 'Exoplanet', 1.10, 0, 'Proxima b', 2);
INSERT INTO public.planet VALUES (5, 'Kepler-186f', 2014, false, 'Exoplanet', 1.10, 0, 'Earth Cousin', 4);
INSERT INTO public.planet VALUES (6, 'TRAPPIST-1e', 2017, false, 'Exoplanet', 0.92, 0, 'Aquarius System', 6);
INSERT INTO public.planet VALUES (7, 'Saturn', 1610, false, 'Gas Giant', 9.45, 82, 'Ringed Planet', 1);
INSERT INTO public.planet VALUES (8, 'Uranus', 1781, false, 'Ice Giant', 4.00, 27, 'Georgium Sidus', 1);
INSERT INTO public.planet VALUES (9, 'Neptune', 1846, false, 'Ice Giant', 3.88, 14, 'Le Verriers Planet', 1);
INSERT INTO public.planet VALUES (10, 'PSO J318.5-22', 2013, true, 'Rogue', 6.50, 0, 'Lonely Planet', 5);
INSERT INTO public.planet VALUES (11, 'Kepler-452b', 2015, false, 'Super-Earth', 1.60, 0, 'Earth 2.0', 4);
INSERT INTO public.planet VALUES (12, '51 Pegasi b', 1995, false, 'Hot Jupiter', 1.05, 0, 'Dimidium', 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', -5000, 'G-Type Main Sequence', 1.00, true, 8, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1915, 'M-Type Red Dwarf', 0.14, true, 2, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 1862, 'A-Type Main Sequence', 1.71, false, 0, 2);
INSERT INTO public.star VALUES (4, 'Kepler-186', 2010, 'M-Type Red Dwarf', 0.48, true, 5, 3);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 1836, 'Red Supergiant', 800.00, false, 0, 4);
INSERT INTO public.star VALUES (6, 'TRAPPIST-1', 1999, 'Ultra-cool Dwarf', 0.11, true, 7, 5);


--
-- Data for Name: supercluster; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.supercluster VALUES (1, 'Laniakea', NULL);
INSERT INTO public.supercluster VALUES (2, 'Virgo', NULL);
INSERT INTO public.supercluster VALUES (3, 'Coma', NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: supercluster_supercluster_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.supercluster_supercluster_id_seq', 1, false);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: supercluster supercluster_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.supercluster
    ADD CONSTRAINT supercluster_name_key UNIQUE (name);


--
-- Name: supercluster supercluster_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.supercluster
    ADD CONSTRAINT supercluster_pkey PRIMARY KEY (supercluster_id);


--
-- Name: galaxy galaxy_supercluster_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_supercluster_id_fkey FOREIGN KEY (supercluster_id) REFERENCES public.supercluster(supercluster_id);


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
-- Name: supercluster supercluster_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.supercluster
    ADD CONSTRAINT supercluster_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

