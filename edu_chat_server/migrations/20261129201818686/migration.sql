BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "chat_message" ADD COLUMN "senderRole" text;
ALTER TABLE "chat_message" ADD COLUMN "subjectName" text;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "room_member" ADD COLUMN "subjectName" text;

--
-- MIGRATION VERSION FOR edu_chat
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('edu_chat', '20261129201818686', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261129201818686', "timestamp" = now();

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
