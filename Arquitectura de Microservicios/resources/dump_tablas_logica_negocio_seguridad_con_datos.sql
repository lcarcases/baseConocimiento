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
-- Name: accion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.accion (
    id_accion integer NOT NULL,
    nombre_accion character varying(255) NOT NULL,
    descripcion_accion character varying(255) NOT NULL,
    id_submodulo integer NOT NULL,
    url_accion character varying(255) NOT NULL,
    activo integer DEFAULT 1,
    fecha_alta timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_actualizacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.accion OWNER TO postgres;

--
-- Name: COLUMN accion.id_accion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.accion.id_accion IS 'Identificador autoincrementable de la tabla';


--
-- Name: COLUMN accion.nombre_accion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.accion.nombre_accion IS 'Nombre de la accion';


--
-- Name: COLUMN accion.descripcion_accion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.accion.descripcion_accion IS 'Descripción de lo que hace la accion';


--
-- Name: COLUMN accion.id_submodulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.accion.id_submodulo IS 'Llave foranea a la tabla submodulo';


--
-- Name: COLUMN accion.url_accion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.accion.url_accion IS 'Url de la accion';


--
-- Name: COLUMN accion.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.accion.activo IS 'Toma valor 1 para indicar que la aplicacion esta activa, 0 para lo contrario';


--
-- Name: COLUMN accion.fecha_alta; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.accion.fecha_alta IS 'Fecha de creacion del registro';


--
-- Name: COLUMN accion.fecha_actualizacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.accion.fecha_actualizacion IS 'Fecha de ultima actualizacion del registro';


--
-- Name: accion_id_accion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.accion_id_accion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.accion_id_accion_seq OWNER TO postgres;

--
-- Name: accion_id_accion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.accion_id_accion_seq OWNED BY public.accion.id_accion;


--
-- Name: aplicacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.aplicacion (
    id_aplicacion integer NOT NULL,
    nombre_aplicacion character varying(255) NOT NULL,
    url_aplicacion character varying(255) NOT NULL,
    activo integer DEFAULT 1,
    fecha_alta timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_actualizacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.aplicacion OWNER TO postgres;

--
-- Name: COLUMN aplicacion.id_aplicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.aplicacion.id_aplicacion IS 'Identificador autoincrementable de la tabla';


--
-- Name: COLUMN aplicacion.nombre_aplicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.aplicacion.nombre_aplicacion IS 'Nombre de la aplicacion';


--
-- Name: COLUMN aplicacion.url_aplicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.aplicacion.url_aplicacion IS 'Url de la aplicacion';


--
-- Name: COLUMN aplicacion.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.aplicacion.activo IS 'Toma valor 1 para indicar que la aplicacion esta activa, 0 para lo contrario';


--
-- Name: COLUMN aplicacion.fecha_alta; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.aplicacion.fecha_alta IS 'Fecha de creacion del registro';


--
-- Name: COLUMN aplicacion.fecha_actualizacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.aplicacion.fecha_actualizacion IS 'Fecha de ultima actualizacion del registro';


--
-- Name: aplicacion_id_aplicacion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.aplicacion_id_aplicacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.aplicacion_id_aplicacion_seq OWNER TO postgres;

--
-- Name: aplicacion_id_aplicacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.aplicacion_id_aplicacion_seq OWNED BY public.aplicacion.id_aplicacion;


--
-- Name: modulo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.modulo (
    id_modulo integer NOT NULL,
    nombre_modulo character varying(255) NOT NULL,
    id_aplicacion integer NOT NULL,
    activo integer DEFAULT 1,
    fecha_alta timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_actualizacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.modulo OWNER TO postgres;

--
-- Name: COLUMN modulo.id_modulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.modulo.id_modulo IS 'Identificador autoincrementable de la tabla';


--
-- Name: COLUMN modulo.nombre_modulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.modulo.nombre_modulo IS 'Nombre de la aplicacion';


--
-- Name: COLUMN modulo.id_aplicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.modulo.id_aplicacion IS 'Llave foranea a la tabla aplicacion';


--
-- Name: COLUMN modulo.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.modulo.activo IS 'Toma valor 1 para indicar que la aplicacion esta activa, 0 para lo contrario';


--
-- Name: COLUMN modulo.fecha_alta; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.modulo.fecha_alta IS 'Fecha de creacion del registro';


--
-- Name: COLUMN modulo.fecha_actualizacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.modulo.fecha_actualizacion IS 'Fecha de ultima actualizacion del registro';


--
-- Name: modulo_id_modulo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.modulo_id_modulo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.modulo_id_modulo_seq OWNER TO postgres;

--
-- Name: modulo_id_modulo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.modulo_id_modulo_seq OWNED BY public.modulo.id_modulo;


--
-- Name: rol; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rol (
    id_rol integer NOT NULL,
    clave_rol character varying(255) NOT NULL,
    nombre_rol character varying(255) NOT NULL,
    activo integer DEFAULT 1,
    fecha_alta timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_actualizacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.rol OWNER TO postgres;

--
-- Name: COLUMN rol.id_rol; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rol.id_rol IS 'Identificador autoincrementable de la tabla';


--
-- Name: COLUMN rol.clave_rol; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rol.clave_rol IS 'Clave del rol';


--
-- Name: COLUMN rol.nombre_rol; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rol.nombre_rol IS 'Nombre del rol';


--
-- Name: COLUMN rol.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rol.activo IS 'Toma valor 1 para indicar que el rol esta activo, 0 para lo contrario';


--
-- Name: COLUMN rol.fecha_alta; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rol.fecha_alta IS 'Fecha de creacion del registro';


--
-- Name: COLUMN rol.fecha_actualizacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rol.fecha_actualizacion IS 'Fecha de ultima actualizacion del registro';


--
-- Name: rol_accion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rol_accion (
    id_rol_accion integer NOT NULL,
    id_rol integer NOT NULL,
    id_accion integer NOT NULL,
    activo integer DEFAULT 1,
    fecha_alta timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_actualizacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.rol_accion OWNER TO postgres;

--
-- Name: COLUMN rol_accion.id_rol_accion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rol_accion.id_rol_accion IS 'Identificador de la relacion entre un rol y una accion';


--
-- Name: COLUMN rol_accion.id_rol; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rol_accion.id_rol IS 'Identificador del rol';


--
-- Name: COLUMN rol_accion.id_accion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rol_accion.id_accion IS 'Identificador de la accion';


--
-- Name: COLUMN rol_accion.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rol_accion.activo IS 'Toma valor 1 para indicar que el rol-accion esta activo, 0 para lo contrario';


--
-- Name: COLUMN rol_accion.fecha_alta; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rol_accion.fecha_alta IS 'Fecha de creacion del registro';


--
-- Name: COLUMN rol_accion.fecha_actualizacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rol_accion.fecha_actualizacion IS 'Fecha de ultima actualizacion del registro';


--
-- Name: rol_accion_id_rol_accion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.rol_accion_id_rol_accion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rol_accion_id_rol_accion_seq OWNER TO postgres;

--
-- Name: rol_accion_id_rol_accion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.rol_accion_id_rol_accion_seq OWNED BY public.rol_accion.id_rol_accion;


--
-- Name: rol_id_rol_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.rol_id_rol_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rol_id_rol_seq OWNER TO postgres;

--
-- Name: rol_id_rol_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.rol_id_rol_seq OWNED BY public.rol.id_rol;


--
-- Name: submodulo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.submodulo (
    id_submodulo integer NOT NULL,
    nombre_submodulo character varying(255) NOT NULL,
    id_modulo integer NOT NULL,
    url_submodulo character varying(255) NOT NULL,
    activo integer DEFAULT 1,
    fecha_alta timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_actualizacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.submodulo OWNER TO postgres;

--
-- Name: COLUMN submodulo.id_submodulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.submodulo.id_submodulo IS 'Identificador autoincrementable de la tabla';


--
-- Name: COLUMN submodulo.nombre_submodulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.submodulo.nombre_submodulo IS 'Nombre del submodulo';


--
-- Name: COLUMN submodulo.id_modulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.submodulo.id_modulo IS 'Llave foranea a la tabla modulo';


--
-- Name: COLUMN submodulo.url_submodulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.submodulo.url_submodulo IS 'Url del submodulo';


--
-- Name: COLUMN submodulo.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.submodulo.activo IS 'Toma valor 1 para indicar que la aplicacion esta activa, 0 para lo contrario';


--
-- Name: COLUMN submodulo.fecha_alta; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.submodulo.fecha_alta IS 'Fecha de creacion del registro';


--
-- Name: COLUMN submodulo.fecha_actualizacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.submodulo.fecha_actualizacion IS 'Fecha de ultima actualizacion del registro';


--
-- Name: submodulo_id_submodulo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.submodulo_id_submodulo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.submodulo_id_submodulo_seq OWNER TO postgres;

--
-- Name: submodulo_id_submodulo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.submodulo_id_submodulo_seq OWNED BY public.submodulo.id_submodulo;


--
-- Name: accion id_accion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.accion ALTER COLUMN id_accion SET DEFAULT nextval('public.accion_id_accion_seq'::regclass);


--
-- Name: aplicacion id_aplicacion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aplicacion ALTER COLUMN id_aplicacion SET DEFAULT nextval('public.aplicacion_id_aplicacion_seq'::regclass);


--
-- Name: modulo id_modulo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modulo ALTER COLUMN id_modulo SET DEFAULT nextval('public.modulo_id_modulo_seq'::regclass);


--
-- Name: rol id_rol; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rol ALTER COLUMN id_rol SET DEFAULT nextval('public.rol_id_rol_seq'::regclass);


--
-- Name: rol_accion id_rol_accion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rol_accion ALTER COLUMN id_rol_accion SET DEFAULT nextval('public.rol_accion_id_rol_accion_seq'::regclass);


--
-- Name: submodulo id_submodulo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.submodulo ALTER COLUMN id_submodulo SET DEFAULT nextval('public.submodulo_id_submodulo_seq'::regclass);


--
-- Data for Name: accion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.accion (id_accion, nombre_accion, descripcion_accion, id_submodulo, url_accion, activo, fecha_alta, fecha_actualizacion) FROM stdin;
1	Visualizar Herramientas	Visualiza todas las herramientas disponibles	1	/herramientas/gestion/visualizar	1	2022-12-29 17:10:03.65007	2022-12-29 17:10:03.65007
2	Añadir Herramienta	Añade una herramienta al catálogo	1	/herramientas/gestion/anadir	1	2022-12-29 17:10:03.660795	2022-12-29 17:10:03.660795
3	Actualizar Herramienta	Actualiza una herramienta del catálogo	1	/herramientas/gestion/actualizar	1	2022-12-29 17:10:03.671962	2022-12-29 17:10:03.671962
4	Eliminar Herramienta	Elimina una herramienta del catálogo	1	/herramientas/gestion/actualizar	1	2022-12-29 17:10:03.682847	2022-12-29 17:10:03.682847
5	Autorizar Herramienta	Autoriza el uso de una herramienta	1	/herramientas/gestion/autorizar	1	2022-12-29 17:10:03.694039	2022-12-29 17:10:03.694039
6	Inhabilitar Herramienta	Inhabilitar el uso de una herramienta	1	/herramientas/gestion/inhabilitar	1	2022-12-29 17:10:03.705223	2022-12-29 17:10:03.705223
7	Proveedor de Herramienta	Da de alta a un nuevo proveedor para un tipo herramienta en particular	1	/herramientas/gestion/proveedor/alta	1	2022-12-29 17:10:03.716983	2022-12-29 17:10:03.716983
\.


--
-- Data for Name: aplicacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.aplicacion (id_aplicacion, nombre_aplicacion, url_aplicacion, activo, fecha_alta, fecha_actualizacion) FROM stdin;
1	caneros	http://caneros:8082	1	2022-12-29 17:10:02.960847	2022-12-29 17:10:02.960847
\.


--
-- Data for Name: modulo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.modulo (id_modulo, nombre_modulo, id_aplicacion, activo, fecha_alta, fecha_actualizacion) FROM stdin;
1	Herramientas	1	1	2022-12-29 17:10:03.126896	2022-12-29 17:10:03.126896
\.


--
-- Data for Name: rol; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rol (id_rol, clave_rol, nombre_rol, activo, fecha_alta, fecha_actualizacion) FROM stdin;
1	ADMIN	Administrador Caneros	1	2022-12-29 17:10:03.935886	2022-12-29 17:10:03.935886
2	GH	Gestor de Herramientas	1	2022-12-29 17:10:03.946553	2022-12-29 17:10:03.946553
\.


--
-- Data for Name: rol_accion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rol_accion (id_rol_accion, id_rol, id_accion, activo, fecha_alta, fecha_actualizacion) FROM stdin;
1	1	1	1	2022-12-29 17:10:04.157065	2022-12-29 17:10:04.157065
2	1	2	1	2022-12-29 17:10:04.168	2022-12-29 17:10:04.168
3	1	3	1	2022-12-29 17:10:04.179038	2022-12-29 17:10:04.179038
4	1	4	1	2022-12-29 17:10:04.19014	2022-12-29 17:10:04.19014
5	1	5	1	2022-12-29 17:10:04.201229	2022-12-29 17:10:04.201229
6	1	6	1	2022-12-29 17:10:04.212466	2022-12-29 17:10:04.212466
7	1	7	1	2022-12-29 17:10:04.223361	2022-12-29 17:10:04.223361
8	2	5	1	2022-12-29 17:10:04.234699	2022-12-29 17:10:04.234699
9	2	6	1	2022-12-29 17:10:04.245534	2022-12-29 17:10:04.245534
10	2	7	1	2022-12-29 17:10:04.256543	2022-12-29 17:10:04.256543
\.


--
-- Data for Name: submodulo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.submodulo (id_submodulo, nombre_submodulo, id_modulo, url_submodulo, activo, fecha_alta, fecha_actualizacion) FROM stdin;
1	Gestion de Herramientas	1	/herramientas/gestion	1	2022-12-29 17:10:03.404913	2022-12-29 17:10:03.404913
\.


--
-- Name: accion_id_accion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.accion_id_accion_seq', 7, true);


--
-- Name: aplicacion_id_aplicacion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.aplicacion_id_aplicacion_seq', 1, true);


--
-- Name: modulo_id_modulo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.modulo_id_modulo_seq', 1, true);


--
-- Name: rol_accion_id_rol_accion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.rol_accion_id_rol_accion_seq', 10, true);


--
-- Name: rol_id_rol_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.rol_id_rol_seq', 2, true);


--
-- Name: submodulo_id_submodulo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.submodulo_id_submodulo_seq', 1, true);


--
-- Name: accion accion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.accion
    ADD CONSTRAINT accion_pkey PRIMARY KEY (id_accion);


--
-- Name: aplicacion aplicacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aplicacion
    ADD CONSTRAINT aplicacion_pkey PRIMARY KEY (id_aplicacion);


--
-- Name: modulo modulo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modulo
    ADD CONSTRAINT modulo_pkey PRIMARY KEY (id_modulo);


--
-- Name: rol_accion rol_accion_id_rol_id_accion_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rol_accion
    ADD CONSTRAINT rol_accion_id_rol_id_accion_key UNIQUE (id_rol, id_accion);


--
-- Name: rol_accion rol_accion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rol_accion
    ADD CONSTRAINT rol_accion_pkey PRIMARY KEY (id_rol_accion);


--
-- Name: rol rol_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rol
    ADD CONSTRAINT rol_pkey PRIMARY KEY (id_rol);


--
-- Name: submodulo submodulo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.submodulo
    ADD CONSTRAINT submodulo_pkey PRIMARY KEY (id_submodulo);


--
-- Name: accion set_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_timestamp BEFORE UPDATE ON public.accion FOR EACH ROW EXECUTE FUNCTION public.trigger_set_timestamp();


--
-- Name: aplicacion set_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_timestamp BEFORE UPDATE ON public.aplicacion FOR EACH ROW EXECUTE FUNCTION public.trigger_set_timestamp();


--
-- Name: modulo set_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_timestamp BEFORE UPDATE ON public.modulo FOR EACH ROW EXECUTE FUNCTION public.trigger_set_timestamp();


--
-- Name: rol set_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_timestamp BEFORE UPDATE ON public.rol FOR EACH ROW EXECUTE FUNCTION public.trigger_set_timestamp();


--
-- Name: rol_accion set_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_timestamp BEFORE UPDATE ON public.rol_accion FOR EACH ROW EXECUTE FUNCTION public.trigger_set_timestamp();


--
-- Name: submodulo set_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_timestamp BEFORE UPDATE ON public.submodulo FOR EACH ROW EXECUTE FUNCTION public.trigger_set_timestamp();


--
-- Name: accion fk_accion_submodulo; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.accion
    ADD CONSTRAINT fk_accion_submodulo FOREIGN KEY (id_submodulo) REFERENCES public.submodulo(id_submodulo) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: modulo fk_modulo_aplicacion; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modulo
    ADD CONSTRAINT fk_modulo_aplicacion FOREIGN KEY (id_aplicacion) REFERENCES public.aplicacion(id_aplicacion) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: rol_accion fk_rol_accion_1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rol_accion
    ADD CONSTRAINT fk_rol_accion_1 FOREIGN KEY (id_rol) REFERENCES public.rol(id_rol) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: rol_accion fk_rol_accion_2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rol_accion
    ADD CONSTRAINT fk_rol_accion_2 FOREIGN KEY (id_accion) REFERENCES public.accion(id_accion) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: submodulo fk_submodulo_modulo; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.submodulo
    ADD CONSTRAINT fk_submodulo_modulo FOREIGN KEY (id_modulo) REFERENCES public.modulo(id_modulo) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

