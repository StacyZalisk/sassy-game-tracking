-- Table: public.regions

-- DROP TABLE IF EXISTS public.regions;

CREATE TABLE IF NOT EXISTS public.regions
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),
    expansion_id integer,
    name character varying(100) COLLATE pg_catalog."default",
    CONSTRAINT regions_pkey PRIMARY KEY (id),
    CONSTRAINT fk_regions_expansions_1 FOREIGN KEY (expansion_id)
        REFERENCES public.expansions (id) MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE RESTRICT
        NOT VALID
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.regions
    OWNER to postgres;