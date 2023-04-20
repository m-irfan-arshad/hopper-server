import express, { Express, Request, Response } from 'express';
import dotenv from 'dotenv';
import { caseRouter } from "./components/case/case.router";

dotenv.config();
const app: Express = express();
const port = process.env.PORT;

app.use(express.json());

app.use("/api/case", caseRouter)

app.get('/', (req: Request, res: Response) => {
  res.send('hello hopper!')
});

app.listen(port, () => {
  console.log(`listening on port ${port}`)
});