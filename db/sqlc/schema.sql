CREATE EXTENSION IF NOT EXISTS citext;
CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE "directives"(
    "id" SERIAL NOT NULL,
    "website" VARCHAR(255) NOT NULL,
    "selector_type" VARCHAR(255) NOT NULL,
    "selector" CITEXT NOT NULL,
    "directive_type" VARCHAR(255) NOT NULL,
    "directive_data" TEXT NULL,
    "applies_to" TEXT NOT NULL DEFAULT '*',
    "active" BOOLEAN NOT NULL DEFAULT TRUE
);
ALTER TABLE
    "directives" ADD PRIMARY KEY("id");
CREATE INDEX "directives_selector_index" ON
    "directives"("selector");
CREATE INDEX "directives_active_index" ON
    "directives"("active");


CREATE TABLE "users"(
    "id" SERIAL NOT NULL,
    "username" VARCHAR(255) NOT NULL,
    "password" BYTEA,
    "super_admin" BOOLEAN NOT NULL DEFAULT FALSE,
    "enabled" BOOLEAN NOT NULL DEFAULT TRUE
);
ALTER TABLE
    "users" ADD PRIMARY KEY("id");
CREATE INDEX "users_username_index" ON
    "users"("username");


CREATE TABLE "audit_log"(
    "id" SERIAL NOT NULL,
    user_id INTEGER NOT NULL,
    "directive" INTEGER NOT NULL,
    "action" VARCHAR(255) NOT NULL,
    "note" TEXT NULL,
    "time" TIMESTAMP DEFAULT now() NOT NULL
);
ALTER TABLE
    "audit_log" ADD PRIMARY KEY("id");
ALTER TABLE
    "audit_log" ADD CONSTRAINT "audit_log_user_foreign" FOREIGN KEY(user_id) REFERENCES "users"("id");
ALTER TABLE
    "audit_log" ADD CONSTRAINT "audit_log_directive_foreign" FOREIGN KEY("directive") REFERENCES "directives"("id");

create table api_keys
(
    id      serial                                 not null
        constraint api_keys_pk
            primary key,
    user_id integer                                not null
        constraint api_keys_users_id_fk
            references users,
    name    varchar(255)                           not null,
    key     varchar(255) default gen_random_uuid() not null
);

