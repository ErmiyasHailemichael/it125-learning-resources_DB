--
-- PostgreSQL database dump
--

\restrict 7K4dzeBCDsCuTXOKBbfEdrSuY3WeyfvW82MGU6iqQi6xFyjanDZSN4r7ejCFtJV

-- Dumped from database version 18.0 (Postgres.app)
-- Dumped by pg_dump version 18.0 (Postgres.app)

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
-- Name: educational_resources; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.educational_resources (
    id integer NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    url character varying(500),
    category character varying(50) NOT NULL,
    provider_id integer NOT NULL,
    min_age integer DEFAULT 0 NOT NULL,
    eligible_categories character varying(255)
);


--
-- Name: educational_resources_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.educational_resources_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: educational_resources_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.educational_resources_id_seq OWNED BY public.educational_resources.id;


--
-- Name: providers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.providers (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    contact_info text,
    location character varying(255)
);


--
-- Name: providers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.providers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: providers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.providers_id_seq OWNED BY public.providers.id;


--
-- Name: educational_resources id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.educational_resources ALTER COLUMN id SET DEFAULT nextval('public.educational_resources_id_seq'::regclass);


--
-- Name: providers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.providers ALTER COLUMN id SET DEFAULT nextval('public.providers_id_seq'::regclass);


--
-- Name: educational_resources educational_resources_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.educational_resources
    ADD CONSTRAINT educational_resources_pkey PRIMARY KEY (id);


--
-- Name: providers providers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.providers
    ADD CONSTRAINT providers_pkey PRIMARY KEY (id);


--
-- Name: educational_resources educational_resources_provider_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.educational_resources
    ADD CONSTRAINT educational_resources_provider_id_fkey FOREIGN KEY (provider_id) REFERENCES public.providers(id);


--
-- PostgreSQL database dump complete
--

\unrestrict 7K4dzeBCDsCuTXOKBbfEdrSuY3WeyfvW82MGU6iqQi6xFyjanDZSN4r7ejCFtJV

