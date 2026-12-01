BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_setting" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "key" text NOT NULL,
    "value" text NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "app_setting_key_idx" ON "app_setting" USING btree ("key");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "authUserId" text NOT NULL,
    "email" text NOT NULL,
    "fullName" text NOT NULL,
    "role" text NOT NULL,
    "isActive" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "app_user_auth_idx" ON "app_user" USING btree ("authUserId");
CREATE UNIQUE INDEX "app_user_email_idx" ON "app_user" USING btree ("email");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "chat_message" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "roomId" uuid NOT NULL,
    "senderId" uuid NOT NULL,
    "senderName" text NOT NULL,
    "content" text NOT NULL,
    "status" text NOT NULL,
    "type" text NOT NULL,
    "moderatedBy" uuid,
    "moderatedAt" timestamp without time zone,
    "hiddenReason" text,
    "createdAt" timestamp without time zone NOT NULL,
    "deletedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "chat_message_room_created_idx" ON "chat_message" USING btree ("roomId", "createdAt");
CREATE INDEX "chat_message_room_status_idx" ON "chat_message" USING btree ("roomId", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "moderation_audit" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "actorId" uuid NOT NULL,
    "actorName" text NOT NULL,
    "roomId" uuid,
    "action" text NOT NULL,
    "targetType" text,
    "targetId" text,
    "details" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "moderation_audit_room_idx" ON "moderation_audit" USING btree ("roomId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "room" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "schoolId" uuid NOT NULL,
    "type" text NOT NULL,
    "name" text NOT NULL,
    "gradeLevel" text,
    "academicYear" text NOT NULL,
    "isOpen" boolean NOT NULL,
    "studentMessagePolicy" text NOT NULL,
    "joinCode" text,
    "joinCodeRotatedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "room_join_code_idx" ON "room" USING btree ("joinCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "room_member" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "roomId" uuid NOT NULL,
    "userId" uuid NOT NULL,
    "role" text NOT NULL,
    "status" text NOT NULL,
    "frozenUntil" timestamp without time zone,
    "joinedAt" timestamp without time zone NOT NULL,
    "lastReadAt" timestamp without time zone,
    "lastReadMessageId" uuid,
    "removedAt" timestamp without time zone,
    "removedBy" uuid
);

-- Indexes
CREATE UNIQUE INDEX "room_member_room_user_idx" ON "room_member" USING btree ("roomId", "userId");
CREATE INDEX "room_member_user_idx" ON "room_member" USING btree ("userId");


--
-- MIGRATION VERSION FOR edu_chat
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('edu_chat', '20261128210535327', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261128210535327', "timestamp" = now();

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
