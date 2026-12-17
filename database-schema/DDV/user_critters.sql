-- Table: public.user_critters

-- DROP TABLE IF EXISTS public.user_critters;

CREATE TABLE IF NOT EXISTS public.user_critters
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),
    user_id integer NOT NULL,
    critter_id integer NOT NULL,
    level integer NOT NULL DEFAULT 1,
    CONSTRAINT user_critters_pkey PRIMARY KEY (id),
    CONSTRAINT "fk1_user-critters_critters" FOREIGN KEY (critter_id)
        REFERENCES public.critters (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
        NOT VALID,
    CONSTRAINT "fk1_user-critters_users" FOREIGN KEY (user_id)
        REFERENCES public.users (user_id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
        NOT VALID
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.user_critters
    OWNER to postgres;