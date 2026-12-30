-- Table: public.expansions

-- DROP TABLE IF EXISTS public.expansions;

CREATE TABLE IF NOT EXISTS public.expansions
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),
    expansion_name character varying(100) COLLATE pg_catalog."default",
    release_date date,
    CONSTRAINT expansions_pkey PRIMARY KEY (id)
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.expansions
    OWNER to postgres;