--
-- PostgreSQL database dump
--

\restrict 

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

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
-- Name: catalogo_visual_pecas; Type: TABLE; Schema: public; Owner: n8n_user
--

CREATE TABLE public.catalogo_visual_pecas (
    id integer NOT NULL,
    peca character varying(60) NOT NULL,
    titulo character varying(150) NOT NULL,
    palavras_chave text NOT NULL,
    imagem_url text NOT NULL,
    ativo boolean DEFAULT true NOT NULL
);


ALTER TABLE public.catalogo_visual_pecas OWNER TO n8n_user;

--
-- Name: catalogo_visual_pecas_id_seq; Type: SEQUENCE; Schema: public; Owner: n8n_user
--

CREATE SEQUENCE public.catalogo_visual_pecas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.catalogo_visual_pecas_id_seq OWNER TO n8n_user;

--
-- Name: catalogo_visual_pecas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: n8n_user
--

ALTER SEQUENCE public.catalogo_visual_pecas_id_seq OWNED BY public.catalogo_visual_pecas.id;


--
-- Name: n8n_chat_histories; Type: TABLE; Schema: public; Owner: n8n_user
--

CREATE TABLE public.n8n_chat_histories (
    id integer NOT NULL,
    session_id character varying(255) NOT NULL,
    message jsonb NOT NULL
);


ALTER TABLE public.n8n_chat_histories OWNER TO n8n_user;

--
-- Name: n8n_chat_histories_id_seq; Type: SEQUENCE; Schema: public; Owner: n8n_user
--

CREATE SEQUENCE public.n8n_chat_histories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.n8n_chat_histories_id_seq OWNER TO n8n_user;

--
-- Name: n8n_chat_histories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: n8n_user
--

ALTER SEQUENCE public.n8n_chat_histories_id_seq OWNED BY public.n8n_chat_histories.id;


--
-- Name: catalogo_visual_pecas id; Type: DEFAULT; Schema: public; Owner: n8n_user
--

ALTER TABLE ONLY public.catalogo_visual_pecas ALTER COLUMN id SET DEFAULT nextval('public.catalogo_visual_pecas_id_seq'::regclass);


--
-- Name: n8n_chat_histories id; Type: DEFAULT; Schema: public; Owner: n8n_user
--

ALTER TABLE ONLY public.n8n_chat_histories ALTER COLUMN id SET DEFAULT nextval('public.n8n_chat_histories_id_seq'::regclass);


--
-- Name: catalogo_visual_pecas catalogo_visual_pecas_pkey; Type: CONSTRAINT; Schema: public; Owner: n8n_user
--

ALTER TABLE ONLY public.catalogo_visual_pecas
    ADD CONSTRAINT catalogo_visual_pecas_pkey PRIMARY KEY (id);


--
-- Name: n8n_chat_histories n8n_chat_histories_pkey; Type: CONSTRAINT; Schema: public; Owner: n8n_user
--

ALTER TABLE ONLY public.n8n_chat_histories
    ADD CONSTRAINT n8n_chat_histories_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict 

--
-- PostgreSQL database dump
--

\restrict 

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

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
-- Data for Name: catalogo_visual_pecas; Type: TABLE DATA; Schema: public; Owner: n8n_user
--

COPY public.catalogo_visual_pecas (id, peca, titulo, palavras_chave, imagem_url, ativo) FROM stdin;
1	Tela	Telas Android: Incell, Oled e Original China	tela oled, tela incell, tela incel, original china, nacional, android, qualidade tela	https://drive.google.com/file/d/19r_Z-bn2QLc4-SSVGeRZFHAu3OjaUR1b/view?usp=sharing	t
2	Tela	Tela iphone: Incell, Oled, Soft Oled	tela oled, tela incell, soft oled, iphone, tela qualidade	https://drive.google.com/file/d/12IYV8lWcp9tDL1GucWussod5_WVEQ8TV/view?usp=sharing	t
\.


--
-- Name: catalogo_visual_pecas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: n8n_user
--

SELECT pg_catalog.setval('public.catalogo_visual_pecas_id_seq', 2, true);


--
-- PostgreSQL database dump complete
--

\unrestrict 

