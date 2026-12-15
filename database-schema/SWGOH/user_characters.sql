-- Table: public.user_characters

-- DROP TABLE IF EXISTS public.user_characters;

CREATE TABLE IF NOT EXISTS public.user_characters
(
    character_id integer NOT NULL,
    user_id integer NOT NULL,
    user_character_id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),
    current_focus character(1) COLLATE pg_catalog."default",
    level integer NOT NULL,
    stars integer NOT NULL,
    mods character(1) COLLATE pg_catalog."default",
    gear_i date NOT NULL,
    gear_ii date,
    gear_iii date,
    gear_iv date,
    gear_v date,
    gear_vi date,
    gear_vii date,
    gear_viii date,
    gear_ix date,
    gear_x date,
    gear_xi date,
    gear_xii date,
    gear_xiii date,
    relic_1 date,
    relic_2 date,
    relic_3 date,
    relic_4 date,
    relic_5 date,
    relic_6 date,
    relic_7 date,
    relic_8 date,
    relic_9 date,
    relic_10 date,
    CONSTRAINT user_characters_pkey PRIMARY KEY (character_id, user_id),
    CONSTRAINT user_characters_fk1_characters FOREIGN KEY (character_id)
        REFERENCES public.characters (character_id) MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE RESTRICT
        NOT VALID,
    CONSTRAINT user_characters_fk2_users FOREIGN KEY (user_id)
        REFERENCES public.users (user_id) MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE RESTRICT
        NOT VALID
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.user_characters
    OWNER to postgres;
-- Index: fki_user_characters_fk1

-- DROP INDEX IF EXISTS public.fki_user_characters_fk1;

CREATE INDEX IF NOT EXISTS fki_user_characters_fk1
    ON public.user_characters USING btree
    (character_id ASC NULLS LAST)
    WITH (fillfactor=100, deduplicate_items=True)
    TABLESPACE pg_default;
-- Index: fki_user_characters_fk1_characters

-- DROP INDEX IF EXISTS public.fki_user_characters_fk1_characters;

CREATE INDEX IF NOT EXISTS fki_user_characters_fk1_characters
    ON public.user_characters USING btree
    (character_id ASC NULLS LAST)
    WITH (fillfactor=100, deduplicate_items=True)
    TABLESPACE pg_default;
-- Index: fki_user_characters_fk2_users

-- DROP INDEX IF EXISTS public.fki_user_characters_fk2_users;

CREATE INDEX IF NOT EXISTS fki_user_characters_fk2_users
    ON public.user_characters USING btree
    (user_id ASC NULLS LAST)
    WITH (fillfactor=100, deduplicate_items=True)
    TABLESPACE pg_default;