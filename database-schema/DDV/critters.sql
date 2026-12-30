-- Table: public.critters

-- DROP TABLE IF EXISTS public.critters;

CREATE TABLE IF NOT EXISTS public.critters
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),
    type character varying(50) COLLATE pg_catalog."default" NOT NULL,
    color character varying(50) COLLATE pg_catalog."default" NOT NULL,
    helper_function character varying(100) COLLATE pg_catalog."default" NOT NULL,
    biome integer NOT NULL,
    CONSTRAINT critters_pkey PRIMARY KEY (id),
    CONSTRAINT fk1_critters_biomes FOREIGN KEY (biome)
        REFERENCES public.biomes (id) MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE RESTRICT
        NOT VALID
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.critters
    OWNER to postgres;