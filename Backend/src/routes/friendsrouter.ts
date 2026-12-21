import { Router } from "express";
import {
  respondToFriendRequest,
  searchFriendsController,
  sendFriendRequestController,
  updateFriendshipStatusController,
  viewFriendRequests,
} from "../features/Friends/friends.controller.js";

const friendsRouter = Router();

// authMiddleware is mounted on /friends in rootrouter.ts
friendsRouter.get("/search", searchFriendsController);
friendsRouter.post("/request", sendFriendRequestController);
friendsRouter.get("/requests", viewFriendRequests);
friendsRouter.patch("/request", respondToFriendRequest);
friendsRouter.post("/status", updateFriendshipStatusController);

export default friendsRouter;
