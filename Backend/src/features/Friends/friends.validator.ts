import { z } from "zod";

export const friendSearchSchema = z.object({
  username: z
    .string({ error: "Username is required" })
    .trim()
    .toLowerCase()
    .min(1, "Username query cannot be empty")
    .max(20, "Username query too long"),
});

export const sendFriendRequestSchema = z.object({
  receiverId: z.number().int().positive(),
});

export const respondToFriendRequestSchema = z.object({
  id: z.number().int().positive(), // profile1Id — the original sender's userId
  action: z.enum(["accepted", "blocked"]),
});

export const updateFriendshipStatusSchema = z.object({
  friendId: z.number().int().positive(),
  status: z.enum(["pending", "accepted", "blocked"]),
});

export type RespondToFriendRequestInput = z.infer<
  typeof respondToFriendRequestSchema
>;
export type UpdateFriendshipStatusInput = z.infer<
  typeof updateFriendshipStatusSchema
>;
export type SendFriendRequestInput = z.infer<typeof sendFriendRequestSchema>;

export type FriendSearchInput = z.infer<typeof friendSearchSchema>;
