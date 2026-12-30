-- Table: public.biomes

-- DROP TABLE IF EXISTS public.biomes;

CREATE TABLE IF NOT EXISTS public.biomes
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),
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