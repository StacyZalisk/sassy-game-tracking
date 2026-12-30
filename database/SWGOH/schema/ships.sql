-- Table: public.ships

-- DROP TABLE IF EXISTS public.ships;

CREATE TABLE IF NOT EXISTS public.ships
(
    ship_id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),
    name character varying(100) COLLATE pg_catalog."default" NOT NULL,
    alignment character varying(10) COLLATE pg_catalog."default",
    role character varying(20) COLLATE pg_catalog."default",
    shard_farm_type character varying(10) COLLATE pg_catalog."default",
    CONSTRAINT ships_pkey PRIMARY KEY (ship_id)
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.ships
    OWNER to postgres;