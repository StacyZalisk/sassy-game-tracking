-- Table: public.regions

-- DROP TABLE IF EXISTS public.regions;

CREATE TABLE IF NOT EXISTS public.regions
(
    id integer NOT NULL DEFAULT nextval('regions_id_seq'::regclass),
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