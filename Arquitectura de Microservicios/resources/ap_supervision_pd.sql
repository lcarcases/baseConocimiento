--
-- PostgreSQL database dump
--

-- Dumped from database version 12.14 (Ubuntu 12.14-0ubuntu0.20.04.1)
-- Dumped by pg_dump version 12.14 (Ubuntu 12.14-0ubuntu0.20.04.1)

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
-- Name: tb_cat_etapa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_cat_etapa (
    id_nu_etapa integer NOT NULL,
    id_nu_usuario integer NOT NULL,
    ln_nombre_etapa character(300) NOT NULL,
    sn_folio character(10) DEFAULT ''::bpchar NOT NULL,
    dtm_fecha_alta timestamp without time zone NOT NULL,
    dtm_fecha_actualizacion timestamp without time zone NOT NULL,
    ind_activo integer NOT NULL
);


ALTER TABLE public.tb_cat_etapa OWNER TO postgres;

--
-- Name: tb_cat_etapa_id_nu_etapa_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_cat_etapa_id_nu_etapa_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tb_cat_etapa_id_nu_etapa_seq OWNER TO postgres;

--
-- Name: tb_cat_etapa_id_nu_etapa_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_cat_etapa_id_nu_etapa_seq OWNED BY public.tb_cat_etapa.id_nu_etapa;


--
-- Name: tb_cat_etapa id_nu_etapa; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_cat_etapa ALTER COLUMN id_nu_etapa SET DEFAULT nextval('public.tb_cat_etapa_id_nu_etapa_seq'::regclass);


--
-- Data for Name: tb_cat_etapa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tb_cat_etapa (id_nu_etapa, id_nu_usuario, ln_nombre_etapa, sn_folio, dtm_fecha_alta, dtm_fecha_actualizacion, ind_activo) FROM stdin;
1	21801	Etapa 1 Postgres                                                                                                                                                                                                                                                                                            	E001      	2022-04-25 11:36:28.157971	2022-04-25 11:36:28.157971	1
2	21801	Etapa 2 Postgres                                                                                                                                                                                                                                                                                            	E002      	2022-04-25 11:42:35.553025	2022-04-25 11:42:35.553025	1
3	21801	Etapa 3 Postgres                                                                                                                                                                                                                                                                                            	E003      	2022-04-25 11:43:16.253227	2022-04-25 11:43:16.253227	1
4	21801	Etapa 4 Postgres                                                                                                                                                                                                                                                                                            	E004      	2022-04-25 11:43:31.935822	2022-04-25 11:43:31.935822	1
5	21801	Etapa 5 Postgres                                                                                                                                                                                                                                                                                            	E005      	2022-04-25 11:43:50.634966	2022-04-25 11:43:50.634966	1
\.


--
-- Name: tb_cat_etapa_id_nu_etapa_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_cat_etapa_id_nu_etapa_seq', 5, true);


--
-- Name: tb_cat_etapa tb_cat_etapa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_cat_etapa
    ADD CONSTRAINT tb_cat_etapa_pkey PRIMARY KEY (id_nu_etapa);


--
-- PostgreSQL database dump complete
--

