-- Restores the GIN trigram index dropped by 20260822090804_index_on_username.
-- Note: Prisma cannot express gin_trgm_ops in schema.prisma, so review generated
-- migrations from `prisma migrate dev` to ensure this index is not dropped again.
CREATE EXTENSION IF NOT EXISTS pg_trgm;

CREATE INDEX IF NOT EXISTS "profile_username_trgm_idx"
ON "Profile"
USING GIN ("username" gin_trgm_ops);
