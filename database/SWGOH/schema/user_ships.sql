-- Table: public.user_ships

-- DROP TABLE IF EXISTS public.user_ships;

CREATE TABLE IF NOT EXISTS public.user_ships
(
    ship_id integer NOT NULL,
    user_id integer NOT NULL,
    user_ship_id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),
    level integer,
    stars integer,
    unlock_date date,
    CONSTRAINT user_ships_pkey PRIMARY KEY (ship_id, user_id),
    CONSTRAINT user_ships_fk1_ships FOREIGN KEY (ship_id)
        REFERENCES public.ships (ship_id) MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE RESTRICT
        NOT VALID,
    CONSTRAINT user_ships_fk2_users FOREIGN KEY (user_id)
        REFERENCES public.users (user_id) MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE RESTRICT
        NOT VALID
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.user_ships
    OWNER to postgres;
-- Index: fki_user_ships_fk1_ships

-- DROP INDEX IF EXISTS public.fki_user_ships_fk1_ships;

CREATE INDEX IF NOT EXISTS fki_user_ships_fk1_ships
    ON public.user_ships USING btree
    (ship_id ASC NULLS LAST)
    WITH (fillfactor=100, deduplicate_items=True)
    TABLESPACE pg_default;
-- Index: fki_user_ships_fk2_users

-- DROP INDEX IF EXISTS public.fki_user_ships_fk2_users;

CREATE INDEX IF NOT EXISTS fki_user_ships_fk2_users
    ON public.user_ships USING btree
    (user_id ASC NULLS LAST)
    WITH (fillfactor=100, deduplicate_items=True)
    TABLESPACE pg_default;