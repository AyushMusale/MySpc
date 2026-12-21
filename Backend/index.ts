import "dotenv/config";
import express from "express";
import cors from "cors";
import { rootRouter } from "./src/routes/rootrouter.js";
import { assertRequiredEnv } from "./src/utils/requireEnv.js";

assertRequiredEnv([
  "DATABASE_URL",
  "ACCESS_TOKEN_SECRET",
  "REFRESH_TOKEN_SECRET",
  "UPSTASH_REDIS_REST_URL",
  "UPSTASH_REDIS_REST_TOKEN",
  "RESEND_API_KEY",
  "RESEND_FROM_EMAIL",
]);

const app = express();
const PORT = Number(process.env.PORT ?? 3069);


app.use(cors({
  origin: process.env.FRONTEND_URL,
  credentials: true,
}));
app.use(express.json());

app.use("/api/myspc", rootRouter);

app.listen(PORT, () => {
  console.log(`Server is running on ${PORT} ...`);
});
