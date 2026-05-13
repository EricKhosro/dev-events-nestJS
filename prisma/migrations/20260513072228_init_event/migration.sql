-- CreateEnum
CREATE TYPE "EventMode" AS ENUM ('Online', 'Offline', 'Hybrid');

-- CreateTable
CREATE TABLE "Event" (
    "id" TEXT NOT NULL,
    "title" VARCHAR(100) NOT NULL,
    "slug" TEXT NOT NULL,
    "description" VARCHAR(1000) NOT NULL,
    "overview" VARCHAR(500) NOT NULL,
    "image" TEXT NOT NULL,
    "venue" TEXT NOT NULL,
    "location" TEXT NOT NULL,
    "date" VARCHAR(10) NOT NULL,
    "time" VARCHAR(5) NOT NULL,
    "mode" "EventMode" NOT NULL,
    "audience" TEXT NOT NULL,
    "agenda" TEXT[],
    "organizer" TEXT NOT NULL,
    "tags" TEXT[],
    "createdBy" TEXT NOT NULL,
    "approved" BOOLEAN NOT NULL DEFAULT false,
    "deleted" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Event_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Event_slug_key" ON "Event"("slug");

-- CreateIndex
CREATE INDEX "Event_createdBy_idx" ON "Event"("createdBy");

-- CreateIndex
CREATE INDEX "Event_approved_idx" ON "Event"("approved");

-- CreateIndex
CREATE INDEX "Event_deleted_idx" ON "Event"("deleted");
