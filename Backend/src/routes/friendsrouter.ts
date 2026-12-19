import { Router } from "express";
import {
  respondToFriendRequest,
  searchFriendsController,
  sendFriendRequestController,
  updateFriendshipStatusController,
  viewFriendRequests,
} from "../features/Friends/friends.controller.js";
import { authMiddleware } from "../features/Auth/auth.middleware.js";

const friendsRouter = Router();

// Auth runs before the search so user identifiers are never exposed to guests.
friendsRouter.get("/search", authMiddleware, searchFriendsController);
friendsRouter.post("/request", authMiddleware, sendFriendRequestController);
friendsRouter.get("/requests", authMiddleware, viewFriendRequests);
friendsRouter.patch("/request", authMiddleware, respondToFriendRequest);
friendsRouter.post("/status", authMiddleware, updateFriendshipStatusController);

export default friendsRouter;
