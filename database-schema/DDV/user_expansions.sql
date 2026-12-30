-- Table: public.user_expansions

-- DROP TABLE IF EXISTS public.user_expansions;

CREATE TABLE IF NOT EXISTS public.user_expansions
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),
    user_id integer,
    expansion_id integer,
    CONSTRAINT user_expansions_pkey PRIMARY KEY (id),
    CONSTRAINT fk_user_expansions_expansions_1 FOREIGN KEY (expansion_id)
        REFERENCES public.expansions (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,
    CONSTRAINT fk_user_expansions_users_1 FOREIGN KEY (user_id)
        REFERENCES public.users (user_id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.user_expansions
    OWNER to postgres;