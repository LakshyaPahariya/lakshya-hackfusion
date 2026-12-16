BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "calorie_goal" (
    "id" bigserial PRIMARY KEY,
    "dailyGoal" bigint NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "meal_log" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "calories" bigint NOT NULL,
    "mealType" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR hackfusion_app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hackfusion_app', '20261216205959294', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216205959294', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
