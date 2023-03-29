-- CreateTable
CREATE TABLE "cases" (
    "case_id" SERIAL NOT NULL,
    "fhir_resource_id" TEXT,
    "create_time" TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP,
    "update_time" TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP,
    "patient_id" INTEGER NOT NULL,
    "scheduling_id" INTEGER NOT NULL,
    "procedure_tab_id" INTEGER NOT NULL,
    "vendor_confirmation" TEXT NOT NULL DEFAULT 'Incomplete',

    CONSTRAINT "cases_pkey" PRIMARY KEY ("case_id")
);

-- CreateTable
CREATE TABLE "patient" (
    "patient_id" SERIAL NOT NULL,
    "fhir_resource_id" TEXT,
    "first_name" TEXT DEFAULT '',
    "middle_name" TEXT DEFAULT '',
    "last_name" TEXT DEFAULT '',
    "mrn" TEXT DEFAULT '',
    "address" TEXT DEFAULT '',
    "city" TEXT DEFAULT '',
    "state_id" INTEGER,
    "zip" TEXT DEFAULT '',
    "sex_id" INTEGER,
    "mobile_phone" TEXT DEFAULT '',
    "home_phone" TEXT DEFAULT '',
    "date_of_birth" TIMESTAMP(6),
    "create_time" TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP,
    "update_time" TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "patient_pkey" PRIMARY KEY ("patient_id")
);

-- CreateTable
CREATE TABLE "sex" (
    "sex_id" SERIAL NOT NULL,
    "sexName" TEXT NOT NULL,

    CONSTRAINT "sex_pkey" PRIMARY KEY ("sex_id")
);

-- CreateTable
CREATE TABLE "state" (
    "state_id" SERIAL NOT NULL,
    "stateName" TEXT NOT NULL,

    CONSTRAINT "state_pkey" PRIMARY KEY ("state_id")
);

-- CreateTable
CREATE TABLE "scheduling" (
    "scheduling_id" SERIAL NOT NULL,
    "admission_type_id" INTEGER,
    "location_id" INTEGER,
    "procedure_unit_id" INTEGER,
    "service_line_id" INTEGER,
    "provider_id" INTEGER,
    "procedure_date" TIMESTAMP(6) NOT NULL,

    CONSTRAINT "scheduling_pkey" PRIMARY KEY ("scheduling_id")
);

-- CreateTable
CREATE TABLE "admissionType" (
    "admission_type_id" SERIAL NOT NULL,
    "admissionTypeName" TEXT NOT NULL,

    CONSTRAINT "admissionType_pkey" PRIMARY KEY ("admission_type_id")
);

-- CreateTable
CREATE TABLE "location" (
    "location_id" SERIAL NOT NULL,
    "fhir_resource_id" TEXT NOT NULL,
    "location_name" TEXT NOT NULL,
    "create_time" TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP,
    "update_time" TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "location_pkey" PRIMARY KEY ("location_id")
);

-- CreateTable
CREATE TABLE "procedureUnit" (
    "procedure_unit_id" SERIAL NOT NULL,
    "fhir_resource_id" TEXT NOT NULL,
    "procedure_unit_name" TEXT NOT NULL,
    "locationId" INTEGER NOT NULL,

    CONSTRAINT "procedureUnit_pkey" PRIMARY KEY ("procedure_unit_id")
);

-- CreateTable
CREATE TABLE "serviceLine" (
    "service_line_id" SERIAL NOT NULL,
    "fhir_resource_id" TEXT NOT NULL,
    "service_line_name" TEXT NOT NULL,
    "procedureUnitId" INTEGER NOT NULL,

    CONSTRAINT "serviceLine_pkey" PRIMARY KEY ("service_line_id")
);

-- CreateTable
CREATE TABLE "provider" (
    "provider_id" SERIAL NOT NULL,
    "fhir_resource_id" TEXT NOT NULL,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "address" TEXT,
    "email" TEXT,
    "create_time" TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP,
    "update_time" TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "provider_pkey" PRIMARY KEY ("provider_id")
);

-- CreateTable
CREATE TABLE "ServiceLineToProvider" (
    "serviceLineId" INTEGER NOT NULL,
    "providerId" INTEGER NOT NULL,

    CONSTRAINT "ServiceLineToProvider_pkey" PRIMARY KEY ("serviceLineId","providerId")
);

-- CreateTable
CREATE TABLE "financial" (
    "financial_id" SERIAL NOT NULL,
    "insurance_id" INTEGER,
    "insurance_group_name" TEXT DEFAULT '',
    "insurance_group_number" TEXT DEFAULT '',
    "prior_authorization" TEXT NOT NULL DEFAULT 'Incomplete',
    "prior_auth_id" TEXT DEFAULT '',
    "prior_auth_date" TIMESTAMP(6),
    "create_time" TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP,
    "update_time" TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP,
    "case_id" INTEGER,

    CONSTRAINT "financial_pkey" PRIMARY KEY ("financial_id")
);

-- CreateTable
CREATE TABLE "insurance" (
    "insurance_id" SERIAL NOT NULL,
    "insurance_name" TEXT NOT NULL,

    CONSTRAINT "insurance_pkey" PRIMARY KEY ("insurance_id")
);

-- CreateTable
CREATE TABLE "comment" (
    "comment_id" SERIAL NOT NULL,
    "comment_text" TEXT NOT NULL,
    "user_name" TEXT NOT NULL,
    "case_id" INTEGER,
    "create_time" TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP,
    "update_time" TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "comment_pkey" PRIMARY KEY ("comment_id")
);

-- CreateTable
CREATE TABLE "procedureTab" (
    "procedure_tab_id" SERIAL NOT NULL,
    "procedure_id" INTEGER,
    "approach_id" INTEGER,
    "laterality_id" INTEGER,
    "cpt_code_id" INTEGER,
    "icd_code_id" INTEGER,
    "case_id" INTEGER,
    "anesthesia_notes" TEXT DEFAULT '',

    CONSTRAINT "procedureTab_pkey" PRIMARY KEY ("procedure_tab_id")
);

-- CreateTable
CREATE TABLE "procedure" (
    "procedure_id" SERIAL NOT NULL,
    "procedure_name" TEXT NOT NULL,

    CONSTRAINT "procedure_pkey" PRIMARY KEY ("procedure_id")
);

-- CreateTable
CREATE TABLE "approach" (
    "approach_id" SERIAL NOT NULL,
    "approach_name" TEXT NOT NULL,

    CONSTRAINT "approach_pkey" PRIMARY KEY ("approach_id")
);

-- CreateTable
CREATE TABLE "laterality" (
    "laterality_id" SERIAL NOT NULL,
    "laterality_name" TEXT NOT NULL,

    CONSTRAINT "laterality_pkey" PRIMARY KEY ("laterality_id")
);

-- CreateTable
CREATE TABLE "anesthesia" (
    "anesthesia_id" SERIAL NOT NULL,
    "anesthesia_name" TEXT NOT NULL,

    CONSTRAINT "anesthesia_pkey" PRIMARY KEY ("anesthesia_id")
);

-- CreateTable
CREATE TABLE "cptCode" (
    "cpt_code_id" SERIAL NOT NULL,
    "cpt_code_name" TEXT NOT NULL,

    CONSTRAINT "cptCode_pkey" PRIMARY KEY ("cpt_code_id")
);

-- CreateTable
CREATE TABLE "icdCode" (
    "icd_code_id" SERIAL NOT NULL,
    "icd_code_name" TEXT NOT NULL,

    CONSTRAINT "icdCode_pkey" PRIMARY KEY ("icd_code_id")
);

-- CreateTable
CREATE TABLE "_anesthesiaToprocedureTab" (
    "A" INTEGER NOT NULL,
    "B" INTEGER NOT NULL
);

-- CreateIndex
CREATE UNIQUE INDEX "cases_fhir_resource_id_key" ON "cases"("fhir_resource_id");

-- CreateIndex
CREATE UNIQUE INDEX "cases_scheduling_id_key" ON "cases"("scheduling_id");

-- CreateIndex
CREATE UNIQUE INDEX "cases_procedure_tab_id_key" ON "cases"("procedure_tab_id");

-- CreateIndex
CREATE UNIQUE INDEX "patient_fhir_resource_id_key" ON "patient"("fhir_resource_id");

-- CreateIndex
CREATE UNIQUE INDEX "location_fhir_resource_id_key" ON "location"("fhir_resource_id");

-- CreateIndex
CREATE UNIQUE INDEX "procedureUnit_fhir_resource_id_key" ON "procedureUnit"("fhir_resource_id");

-- CreateIndex
CREATE UNIQUE INDEX "serviceLine_fhir_resource_id_key" ON "serviceLine"("fhir_resource_id");

-- CreateIndex
CREATE UNIQUE INDEX "provider_fhir_resource_id_key" ON "provider"("fhir_resource_id");

-- CreateIndex
CREATE UNIQUE INDEX "_anesthesiaToprocedureTab_AB_unique" ON "_anesthesiaToprocedureTab"("A", "B");

-- CreateIndex
CREATE INDEX "_anesthesiaToprocedureTab_B_index" ON "_anesthesiaToprocedureTab"("B");

-- AddForeignKey
ALTER TABLE "cases" ADD CONSTRAINT "cases_patient_id_fkey" FOREIGN KEY ("patient_id") REFERENCES "patient"("patient_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "cases" ADD CONSTRAINT "cases_scheduling_id_fkey" FOREIGN KEY ("scheduling_id") REFERENCES "scheduling"("scheduling_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "cases" ADD CONSTRAINT "cases_procedure_tab_id_fkey" FOREIGN KEY ("procedure_tab_id") REFERENCES "procedureTab"("procedure_tab_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "patient" ADD CONSTRAINT "patient_sex_id_fkey" FOREIGN KEY ("sex_id") REFERENCES "sex"("sex_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "patient" ADD CONSTRAINT "patient_state_id_fkey" FOREIGN KEY ("state_id") REFERENCES "state"("state_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "scheduling" ADD CONSTRAINT "scheduling_admission_type_id_fkey" FOREIGN KEY ("admission_type_id") REFERENCES "admissionType"("admission_type_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "scheduling" ADD CONSTRAINT "scheduling_location_id_fkey" FOREIGN KEY ("location_id") REFERENCES "location"("location_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "scheduling" ADD CONSTRAINT "scheduling_procedure_unit_id_fkey" FOREIGN KEY ("procedure_unit_id") REFERENCES "procedureUnit"("procedure_unit_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "scheduling" ADD CONSTRAINT "scheduling_service_line_id_fkey" FOREIGN KEY ("service_line_id") REFERENCES "serviceLine"("service_line_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "scheduling" ADD CONSTRAINT "scheduling_provider_id_fkey" FOREIGN KEY ("provider_id") REFERENCES "provider"("provider_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "procedureUnit" ADD CONSTRAINT "procedureUnit_locationId_fkey" FOREIGN KEY ("locationId") REFERENCES "location"("location_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "serviceLine" ADD CONSTRAINT "serviceLine_procedureUnitId_fkey" FOREIGN KEY ("procedureUnitId") REFERENCES "procedureUnit"("procedure_unit_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ServiceLineToProvider" ADD CONSTRAINT "ServiceLineToProvider_serviceLineId_fkey" FOREIGN KEY ("serviceLineId") REFERENCES "serviceLine"("service_line_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ServiceLineToProvider" ADD CONSTRAINT "ServiceLineToProvider_providerId_fkey" FOREIGN KEY ("providerId") REFERENCES "provider"("provider_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "financial" ADD CONSTRAINT "financial_case_id_fkey" FOREIGN KEY ("case_id") REFERENCES "cases"("case_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "financial" ADD CONSTRAINT "financial_insurance_id_fkey" FOREIGN KEY ("insurance_id") REFERENCES "insurance"("insurance_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "comment" ADD CONSTRAINT "comment_case_id_fkey" FOREIGN KEY ("case_id") REFERENCES "cases"("case_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "procedureTab" ADD CONSTRAINT "procedureTab_procedure_id_fkey" FOREIGN KEY ("procedure_id") REFERENCES "procedure"("procedure_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "procedureTab" ADD CONSTRAINT "procedureTab_approach_id_fkey" FOREIGN KEY ("approach_id") REFERENCES "approach"("approach_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "procedureTab" ADD CONSTRAINT "procedureTab_laterality_id_fkey" FOREIGN KEY ("laterality_id") REFERENCES "laterality"("laterality_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "procedureTab" ADD CONSTRAINT "procedureTab_cpt_code_id_fkey" FOREIGN KEY ("cpt_code_id") REFERENCES "cptCode"("cpt_code_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "procedureTab" ADD CONSTRAINT "procedureTab_icd_code_id_fkey" FOREIGN KEY ("icd_code_id") REFERENCES "icdCode"("icd_code_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "_anesthesiaToprocedureTab" ADD CONSTRAINT "_anesthesiaToprocedureTab_A_fkey" FOREIGN KEY ("A") REFERENCES "anesthesia"("anesthesia_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_anesthesiaToprocedureTab" ADD CONSTRAINT "_anesthesiaToprocedureTab_B_fkey" FOREIGN KEY ("B") REFERENCES "procedureTab"("procedure_tab_id") ON DELETE CASCADE ON UPDATE CASCADE;
