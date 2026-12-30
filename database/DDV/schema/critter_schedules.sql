-- Table: public.critter_schedules

-- DROP TABLE IF EXISTS public.critter_schedules;

CREATE TABLE IF NOT EXISTS public.critter_schedules
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),
    critter_id integer NOT NULL,
    day character varying(10) COLLATE pg_catalog."default" NOT NULL,
    start_time time without time zone NOT NULL,
    end_time time without time zone NOT NULL,
    CONSTRAINT critter_schedules_pkey PRIMARY KEY (id),
    CONSTRAINT "fk1_critter-schedules_critters" FOREIGN KEY (critter_id)
        REFERENCES public.critters (id) MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE RESTRICT
        NOT VALID
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.critter_schedules
    OWNER to postgres;