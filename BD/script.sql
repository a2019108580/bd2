-- Table: public.users

-- DROP TABLE IF EXISTS public.users;

CREATE TABLE IF NOT EXISTS public.users
(
    id integer NOT NULL DEFAULT nextval('users_id_seq'::regclass),
    username character varying(512) COLLATE pg_catalog."default" NOT NULL,
    password character varying(512) COLLATE pg_catalog."default" NOT NULL,
    CONSTRAINT users_pkey PRIMARY KEY (id)
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.users
    OWNER to postgres;

-- Table: public.match

-- DROP TABLE IF EXISTS public.match;

CREATE TABLE IF NOT EXISTS public.match
(
    id integer NOT NULL DEFAULT nextval('match_id_seq'::regclass),
    tournament character varying(512) COLLATE pg_catalog."default" NOT NULL,
    date_match timestamp without time zone NOT NULL,
    player1 character varying(512) COLLATE pg_catalog."default" NOT NULL,
    player2 character varying(512) COLLATE pg_catalog."default",
    isover boolean NOT NULL,
    winner integer DEFAULT '-1'::integer,
    users_id bigint NOT NULL,
    new_data bigint NOT NULL DEFAULT 1,
    score text[] COLLATE pg_catalog."default" NOT NULL DEFAULT '{{0,0,0,0},{0,0,0,0}}'::text[],
    CONSTRAINT match_pkey PRIMARY KEY (id),
    CONSTRAINT match_fk1 FOREIGN KEY (users_id)
        REFERENCES public.users (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.match
    OWNER to postgres;