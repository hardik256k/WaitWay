BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "category" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "name" text NOT NULL,
    "hindiName" text NOT NULL,
    "description" text NOT NULL,
    "iconKey" text NOT NULL,
    "sortOrder" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "category_slug_idx" ON "category" USING btree ("slug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "place" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "name" text NOT NULL,
    "categoryId" bigint NOT NULL,
    "serviceType" text NOT NULL,
    "addressArea" text NOT NULL,
    "city" text NOT NULL,
    "description" text NOT NULL,
    "operatingHours" text NOT NULL,
    "isDemoData" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "place_slug_idx" ON "place" USING btree ("slug");
CREATE INDEX "place_category_idx" ON "place" USING btree ("categoryId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "queue_report" (
    "id" bigserial PRIMARY KEY,
    "placeId" bigint NOT NULL,
    "crowdLevel" text NOT NULL,
    "waitMinutes" bigint,
    "hasMeasuredWait" boolean NOT NULL,
    "source" text NOT NULL,
    "isDemoData" boolean NOT NULL,
    "note" text,
    "reportedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "queue_report_place_time_idx" ON "queue_report" USING btree ("placeId", "reportedAt");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "place"
    ADD CONSTRAINT "place_fk_0"
    FOREIGN KEY("categoryId")
    REFERENCES "category"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "queue_report"
    ADD CONSTRAINT "queue_report_fk_0"
    FOREIGN KEY("placeId")
    REFERENCES "place"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR waitway
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('waitway', '20261223181611055-waitway-core', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261223181611055-waitway-core', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
