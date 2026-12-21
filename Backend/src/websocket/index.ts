import "dotenv/config";
import { createServer, Server as HttpServer } from "http";
import { Server } from "socket.io";
import {
  socketAuthMiddleware,
  type SocketUser,
} from "./socketAuth.middleware.js";
import { registerMessagingHandler } from "../features/Messaging/messaging.handler.js";
import { assertRequiredEnv } from "../utils/requireEnv.js";

assertRequiredEnv(["DATABASE_URL", "ACCESS_TOKEN_SECRET"]);

declare module "socket.io" {
  interface SocketData {
    user: SocketUser;
  }
}

const PORT = Number(process.env.WS_PORT ?? 3070);
const httpServer = createServer();

function attachSocketIo(httpServer: HttpServer) {
  const io = new Server(httpServer, {
    cors: {
      origin: process.env.FRONTEND_URL,
      credentials: true,
    },
  });

  io.use(socketAuthMiddleware);

  io.on("connection", (socket) => {
    const { userId } = socket.data.user;
    const room = String(userId);

    socket.join(room);

    socket.emit("connected", {
      message: "hello from MySpc",
      userId,
      room,
    });

    // ── Feature handlers ───────────────────────────────────────────────────
    registerMessagingHandler(io, socket);

    socket.on("disconnect", () => {});
  });

  return io;
}

attachSocketIo(httpServer);

httpServer.listen(PORT, () => {
  console.log(`WebSocket server running on ${PORT}`);
});
