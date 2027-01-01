BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "category_budget" (
    "id" bigserial PRIMARY KEY,
    "ownerId" uuid NOT NULL,
    "category" text NOT NULL,
    "monthKey" text NOT NULL,
    "limitCents" bigint NOT NULL,
    "alertThresholdPercent" bigint NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "budget_owner_cat_month_idx" ON "category_budget" USING btree ("ownerId", "category", "monthKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ledger_transaction" (
    "id" bigserial PRIMARY KEY,
    "ownerId" uuid NOT NULL,
    "title" text NOT NULL,
    "amountCents" bigint NOT NULL,
    "type" text NOT NULL,
    "category" text NOT NULL,
    "note" text,
    "accountName" text NOT NULL,
    "occurredAt" timestamp without time zone NOT NULL,
    "isRecurring" boolean NOT NULL,
    "linkedGoalId" bigint,
    "linkedSubscriptionId" bigint,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "ledger_tx_owner_date_idx" ON "ledger_transaction" USING btree ("ownerId", "occurredAt");
CREATE INDEX "ledger_tx_owner_category_idx" ON "ledger_transaction" USING btree ("ownerId", "category");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "savings_goal" (
    "id" bigserial PRIMARY KEY,
    "ownerId" uuid NOT NULL,
    "name" text NOT NULL,
    "targetCents" bigint NOT NULL,
    "savedCents" bigint NOT NULL,
    "deadline" timestamp without time zone,
    "colorHex" text NOT NULL,
    "iconKey" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "savings_goal_owner_idx" ON "savings_goal" USING btree ("ownerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "subscription" (
    "id" bigserial PRIMARY KEY,
    "ownerId" uuid NOT NULL,
    "name" text NOT NULL,
    "amountCents" bigint NOT NULL,
    "billingCycle" text NOT NULL,
    "category" text NOT NULL,
    "nextRenewalDate" timestamp without time zone NOT NULL,
    "isActive" boolean NOT NULL,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "subscription_owner_renewal_idx" ON "subscription" USING btree ("ownerId", "nextRenewalDate");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_preference" (
    "id" bigserial PRIMARY KEY,
    "ownerId" uuid NOT NULL,
    "displayName" text NOT NULL,
    "currency" text NOT NULL,
    "monthlyIncomeTargetCents" bigint NOT NULL,
    "darkModeEnabled" boolean NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_pref_owner_idx" ON "user_preference" USING btree ("ownerId");


--
-- MIGRATION VERSION FOR pulseledger
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('pulseledger', '20270101161439689', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20270101161439689', "timestamp" = now();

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
