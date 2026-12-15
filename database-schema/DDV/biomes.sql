-- Table: public.biomes

-- DROP TABLE IF EXISTS public.biomes;

CREATE TABLE IF NOT EXISTS public.biomes
(
    id integer NOT NULL DEFAULT nextval('biomes_id_seq'::regclass),
    region_id integer,
    name character varying(100) COLLATE pg_catalog."default",
    CONSTRAINT biomes_pkey PRIMARY KEY (id),
    CONSTRAINT fk_biomes_regions_1 FOREIGN KEY (region_id)
        REFERENCES public.regions (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
        NOT VALID
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.biomes
    OWNER to postgres;