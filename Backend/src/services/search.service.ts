import { prisma } from "../lib/prisma.js";
import { Prisma } from "../generated/prisma/client.js";

interface UserSearchResult {
  userId: number;
  username: string;
  displayName: string;
  avatarUrl: string | null;
}

export const searchService = {
  async searchUsersByUsername(
    query: string,
    currentUserId: number,
    limit: number,
  ): Promise<UserSearchResult[]> {
    try {
      // escape LIKE wildcards so a user typing "_" or "%" is matched literally
      const escaped = query.replace(/[\\%_]/g, "\\$&");
      const contains = `%${escaped}%`;
      const prefix = `${escaped}%`;

      return await prisma.$queryRaw<UserSearchResult[]>(Prisma.sql`
  SELECT p."userId", p."username", p."displayName", p."avatarUrl"
  FROM "Profile" p
  JOIN "User" u ON u."userId" = p."userId"
  WHERE p."userId" <> ${currentUserId}
    AND u."isVerified" = true
    AND (
      p."username" ILIKE ${contains}
      OR p."displayName" ILIKE ${contains}
      OR p."username" % ${query}
      OR p."displayName" % ${query}
    )
  ORDER BY
    (p."username" ILIKE ${prefix} OR p."displayName" ILIKE ${prefix}) DESC,
    GREATEST(
      similarity(p."username", ${query}),
      similarity(p."displayName", ${query})
    ) DESC,
    p."username" ASC
  LIMIT ${limit}
`);
    } catch (error) {
      console.error("searchService.searchUsersByUsername failed:", error);
      throw error;
    }
  },
};
