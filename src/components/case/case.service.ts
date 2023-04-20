import { db } from "../../../prisma/dbInstantiation";
import { Prisma } from '@prisma/client'
import { Request } from 'express';
import {
    formatDashboardQueryParams,
    formatCreateCaseParams,
    extractDashboardQueryParams,
    includeReferencesObject
} from "./case.helpers";

export const paginationCount = 50;

export const getCases = async (req: Request) => {
    const paginationSkipAmount = (parseInt(<string>req.query["page"]) - 1) * 50; 

    return db.cases.findMany({
        where: formatDashboardQueryParams(extractDashboardQueryParams(req)),
        take: paginationCount,
        skip: paginationSkipAmount,
        orderBy: [
        {
            scheduling: {
            procedureDate: <Prisma.SortOrder>req.query["orderBy"]
            }
        }
        ],
        include: { 
        patient: true,
        scheduling: { include: {provider: true, location: true} }, 
        financial: true
        }
    });
};

export const getCount = async (req: Request) => {  
    return db.cases.count({
        where: formatDashboardQueryParams(extractDashboardQueryParams(req))
    })
};

export const getSingleCase = async (id: number) => {
    return db.cases.findUnique({
        where: {
            caseId: id
          },
          include: {
            financial: { include: {insurance: true}, orderBy: {financialId: 'asc'} },
            patient: {include: {state: true, sex: true}},
            scheduling: { include: {provider: true, location: true, procedureUnit: true, serviceLine: true, admissionType: true} },
            procedureTab: {include: {procedure: true, approach: true, laterality: true, anesthesia: true, cptCode: true, icdCode: true}},
            comment: {orderBy: {createTime: 'desc'}}
        }
    })
}

export const createCase = async (req: Request) => {
    return db.cases.create({
        data: formatCreateCaseParams(req.body),
        include: includeReferencesObject
      }
    )
}

export const updateCase = async (req: Request) => {
    // update case
}