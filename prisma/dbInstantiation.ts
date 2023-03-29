import { PrismaClient } from "@prisma/client";

let db: PrismaClient;

declare global {
  var prisma: PrismaClient | undefined;
}

if (!global.prisma) {
  global.prisma = new PrismaClient({ log: ['query']});
}

db = global.prisma;

export { db };