-- Table: public.characters

-- DROP TABLE IF EXISTS public.characters;

CREATE TABLE IF NOT EXISTS public.characters
(
    character_id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),
    name character varying(100) COLLATE pg_catalog."default",
    alignment character varying(10) COLLATE pg_catalog."default",
    role character varying(10) COLLATE pg_catalog."default",
    shard_farm_type character varying(10) COLLATE pg_catalog."default",
    CONSTRAINT characters_pkey PRIMARY KEY (character_id)
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.characters
    OWNER to postgres;