import express, { Express, Request, Response } from 'express';
import { Prisma, PrismaClient } from '@prisma/client'
import dotenv from 'dotenv';
import moment from "moment";

const prisma = new PrismaClient()

dotenv.config();

const app: Express = express();
const port = process.env.PORT;

interface DashboardQueryParams { 
  searchValue?: string
  dateRangeStart: string
  dateRangeEnd: string
  priorAuthorization?: string;
  vendorConfirmation?: string;
}

interface FilterObject {
  scheduling: object;
  caseId?: object;
  patient?: object;
  priorAuthorization?: object;
  vendorConfirmation?: object;
}

export function formatDashboardQueryParams(params: DashboardQueryParams): Prisma.casesWhereInput   {
  const { searchValue, dateRangeStart, dateRangeEnd, priorAuthorization, vendorConfirmation } = params;
  
  let filterObject: FilterObject = {
      scheduling: {
          procedureDate: {
              gte: moment(dateRangeStart).startOf("day").toDate(),
              lte: moment(dateRangeEnd).endOf("day").toDate()
          },
      },
      ...(priorAuthorization === "Incomplete") && {financial: { some: {priorAuthorization: {contains: "Incomplete"}}}},
      ...(vendorConfirmation === "Incomplete") && {vendorConfirmation: {equals: vendorConfirmation}}
  }

  if (!searchValue) {
      return filterObject
  }

  const nameOne = searchValue.split(' ')[0];
  const nameTwo = searchValue.split(' ')[1];
  const caseId = parseInt(searchValue);
  const isStringNumeric = /^[0-9]+$/gi.test(searchValue);
  if (isStringNumeric) {
      filterObject.caseId = {
              equals: caseId
          }
  } else if (!nameTwo) {
      filterObject.patient = {
          OR: [
              {
                  firstName: {
                  startsWith: nameOne,
                  mode: 'insensitive'
                  },
              },
              {
                  lastName: {
                  startsWith: nameOne,
                  mode: 'insensitive'
                  },
              },
          ]
      }
  }
  else {
      filterObject.patient = {
      AND: [
        {
          OR: [
              { firstName: { startsWith: nameOne, mode: 'insensitive' } },
              { lastName: { startsWith: nameOne, mode: 'insensitive' } }
            ]
        },
        {
          OR: [
              { firstName: { startsWith: nameTwo, mode: 'insensitive' } },
              { lastName: { startsWith: nameTwo, mode: 'insensitive' } }
            ]
        },
      ]
    }
 }
 return filterObject
}

export type FullCase = Prisma.casesGetPayload<{ include: { 
  patient: true, 
  scheduling: { include: {provider: true, location: true, procedureUnit?: true, serviceLine?: true, admissionType?: true} }, 
  financial: true,
  procedureTab?: {include: {procedure?: true, approach?: true, laterality?: true, anesthesia?: true, cptCode?: true, icdCode?: true}},
  comment?: {orderBy: {createTime: 'desc'}}
} }>

export function casesFormatter (cases: FullCase | null): FullCase | null {
  if (cases) {
      const scheduling = cases.scheduling;
      const formattedProvider = (scheduling?.provider) ?  {
          ...scheduling.provider, 
          providerName: (scheduling.provider) ? `${scheduling.provider.firstName} ${scheduling.provider.lastName}` : ''
      } : null;
      
      let newCase = {
          ...cases,
          caseId: cases.caseId,
          fhirResourceId: cases.fhirResourceId,
          scheduling: {
              ...scheduling,
              provider: formattedProvider,
          }
      }
      return newCase
  } else {
      return null;
  }
}

export const paginationCount = 50;

const requiredParams = ['dateRangeStart', 'dateRangeEnd', 'page', 'orderBy'];

app.get('/getCases', async (req: Request, res: Response) => {
  
  const dashboardParams = {
    searchValue: <string>req.query["searchValue"],
    dateRangeStart: <string>req.query["dateRangeStart"],
    dateRangeEnd: <string>req.query["dateRangeEnd"],
    vendorConfirmation: <string>req.query["vendorConfirmation"],
    priorAuthorization: <string>req.query["priorAuthorization"],
  };

  const paginationSkipAmount = (parseInt(<string>req.query["page"]) - 1) * 50;

  try {
    const count = await prisma.cases.count({
      where: formatDashboardQueryParams(dashboardParams)
    });

    const resultPosts = await prisma.cases.findMany({
        where: formatDashboardQueryParams(dashboardParams),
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
    })

    res.json({
      cases: resultPosts.map(function(oldCase) {
        return casesFormatter(oldCase)
      }),
      count: count
    })
  } catch(err: any) {
    res.status(500).json({ message: err.message });
}
})

app.get('/', (req: Request, res: Response) => {
  res.send('hello Hopper!')
});

app.listen(port, () => {
  console.log(`listening on port ${port}`)
});