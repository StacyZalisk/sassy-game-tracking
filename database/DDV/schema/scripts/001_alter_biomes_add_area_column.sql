ALTER TABLE IF EXISTS public.biomes  
RENAME COLUMN name TO biome_name;

ALTER TABLE IF EXISTS public.biomes
ADD COLUMN area character varying(100) COLLATE pg_catalog."default";