import express from "express";
import type { Request, Response } from "express";
import { casesFormatter } from "./case.helpers";
import * as CaseService from "./case.service";

export const caseRouter = express.Router();

caseRouter.get('/getCases', async (request: Request, response: Response) => {
  try {
    const count = await CaseService.getCount(request);
    const cases = await CaseService.getCases(request);
    response.status(200).json({
              cases: cases.map(function(oldCase) {
                return casesFormatter(oldCase)
              }),
              count: count
            })
  } catch(err: any) {
      response.status(500).json({ message: err.message });
}})

caseRouter.get('/:id', async (request: Request, response: Response) => {
  const id = parseInt(request.params.id, 10);
  try {
    const singleCase = await CaseService.getSingleCase(id);
    response.status(200).json(casesFormatter(singleCase))
  } catch (err: any) {
    response.status(500).json({ message: err.message });
  }
})

caseRouter.post('/createCase', async (request: Request, response: Response) => {
  try {
    const newCase = await CaseService.createCase(request);
    response.status(200).json(newCase)
  } catch (err: any) {
    response.status(500).json({ message: err.message });
  }
})
