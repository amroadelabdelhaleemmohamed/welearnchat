BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "app_user" ADD COLUMN "instituteName" text;
ALTER TABLE "app_user" ADD COLUMN "departmentName" text;
ALTER TABLE "app_user" ADD COLUMN "regionName" text;
ALTER TABLE "app_user" ADD COLUMN "phoneNumber" text;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "room" ADD COLUMN "contactPhone" text;

--
-- MIGRATION VERSION FOR edu_chat
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('edu_chat', '20261129192305777', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261129192305777', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261015164015382', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261015164015382', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260924105232991', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260924105232991', "timestamp" = now();


COMMIT;
