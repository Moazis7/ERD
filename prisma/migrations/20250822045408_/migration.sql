/*
  Warnings:

  - You are about to drop the `boqitem` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `grn` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `grnline` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `jobcostledger` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `materialissue` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `materialissueline` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `materialrequest` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `mrline` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `poline` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `project` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `purchaseorder` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `stockbalance` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `stockitem` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `warehouse` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `wbsnode` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropForeignKey
ALTER TABLE `boqitem` DROP FOREIGN KEY `BoqItem_projectId_fkey`;

-- DropForeignKey
ALTER TABLE `grn` DROP FOREIGN KEY `Grn_poId_fkey`;

-- DropForeignKey
ALTER TABLE `grn` DROP FOREIGN KEY `Grn_warehouseId_fkey`;

-- DropForeignKey
ALTER TABLE `grnline` DROP FOREIGN KEY `GrnLine_grnId_fkey`;

-- DropForeignKey
ALTER TABLE `materialissue` DROP FOREIGN KEY `MaterialIssue_warehouseId_fkey`;

-- DropForeignKey
ALTER TABLE `materialissueline` DROP FOREIGN KEY `MaterialIssueLine_issueId_fkey`;

-- DropForeignKey
ALTER TABLE `materialrequest` DROP FOREIGN KEY `MaterialRequest_projectId_fkey`;

-- DropForeignKey
ALTER TABLE `mrline` DROP FOREIGN KEY `MRLine_mrId_fkey`;

-- DropForeignKey
ALTER TABLE `poline` DROP FOREIGN KEY `POLine_poId_fkey`;

-- DropForeignKey
ALTER TABLE `stockbalance` DROP FOREIGN KEY `StockBalance_itemId_fkey`;

-- DropForeignKey
ALTER TABLE `stockbalance` DROP FOREIGN KEY `StockBalance_warehouseId_fkey`;

-- DropForeignKey
ALTER TABLE `wbsnode` DROP FOREIGN KEY `WbsNode_projectId_fkey`;

-- DropTable
DROP TABLE `boqitem`;

-- DropTable
DROP TABLE `grn`;

-- DropTable
DROP TABLE `grnline`;

-- DropTable
DROP TABLE `jobcostledger`;

-- DropTable
DROP TABLE `materialissue`;

-- DropTable
DROP TABLE `materialissueline`;

-- DropTable
DROP TABLE `materialrequest`;

-- DropTable
DROP TABLE `mrline`;

-- DropTable
DROP TABLE `poline`;

-- DropTable
DROP TABLE `project`;

-- DropTable
DROP TABLE `purchaseorder`;

-- DropTable
DROP TABLE `stockbalance`;

-- DropTable
DROP TABLE `stockitem`;

-- DropTable
DROP TABLE `warehouse`;

-- DropTable
DROP TABLE `wbsnode`;

-- CreateTable
CREATE TABLE `projects` (
    `id` VARCHAR(191) NOT NULL,
    `code` VARCHAR(191) NOT NULL,
    `name` VARCHAR(191) NOT NULL,
    `description` VARCHAR(191) NULL,
    `client` VARCHAR(191) NULL,
    `startDate` DATETIME(3) NULL,
    `endDate` DATETIME(3) NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'PLANNED',
    `budget` DOUBLE NULL,
    `currency` VARCHAR(191) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `projects_code_key`(`code`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `wbs_nodes` (
    `id` VARCHAR(191) NOT NULL,
    `projectId` VARCHAR(191) NOT NULL,
    `parentId` VARCHAR(191) NULL,
    `code` VARCHAR(191) NOT NULL,
    `name` VARCHAR(191) NOT NULL,
    `level` INTEGER NOT NULL DEFAULT 1,

    INDEX `wbs_nodes_projectId_idx`(`projectId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `boq_items` (
    `id` VARCHAR(191) NOT NULL,
    `projectId` VARCHAR(191) NOT NULL,
    `wbsId` VARCHAR(191) NULL,
    `itemNo` VARCHAR(191) NOT NULL,
    `description` VARCHAR(191) NOT NULL,
    `uom` VARCHAR(191) NOT NULL,
    `qty` DOUBLE NOT NULL,
    `unitPrice` DOUBLE NOT NULL,
    `costCodeId` VARCHAR(191) NULL,

    INDEX `boq_items_projectId_idx`(`projectId`),
    INDEX `boq_items_wbsId_idx`(`wbsId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `material_requests` (
    `id` VARCHAR(191) NOT NULL,
    `mrNo` VARCHAR(191) NOT NULL,
    `projectId` VARCHAR(191) NULL,
    `wbsId` VARCHAR(191) NULL,
    `requestedBy` VARCHAR(191) NULL,
    `status` ENUM('DRAFT', 'APPROVED', 'REJECTED', 'CLOSED') NOT NULL DEFAULT 'DRAFT',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `material_requests_mrNo_key`(`mrNo`),
    INDEX `material_requests_mrNo_idx`(`mrNo`),
    INDEX `material_requests_projectId_idx`(`projectId`),
    INDEX `material_requests_wbsId_idx`(`wbsId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `mr_lines` (
    `id` VARCHAR(191) NOT NULL,
    `mrId` VARCHAR(191) NOT NULL,
    `description` VARCHAR(191) NOT NULL,
    `qty` DOUBLE NOT NULL,
    `uom` VARCHAR(191) NOT NULL,
    `costCodeId` VARCHAR(191) NULL,

    INDEX `mr_lines_mrId_idx`(`mrId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `purchase_orders` (
    `id` VARCHAR(191) NOT NULL,
    `poNo` VARCHAR(191) NOT NULL,
    `supplier` VARCHAR(191) NOT NULL,
    `projectId` VARCHAR(191) NULL,
    `total` DOUBLE NOT NULL DEFAULT 0,
    `status` ENUM('DRAFT', 'ISSUED', 'RECEIVED', 'CLOSED') NOT NULL DEFAULT 'DRAFT',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `purchase_orders_poNo_key`(`poNo`),
    INDEX `purchase_orders_poNo_idx`(`poNo`),
    INDEX `purchase_orders_projectId_idx`(`projectId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `po_lines` (
    `id` VARCHAR(191) NOT NULL,
    `poId` VARCHAR(191) NOT NULL,
    `description` VARCHAR(191) NOT NULL,
    `qty` DOUBLE NOT NULL,
    `unitPrice` DOUBLE NOT NULL,
    `costCodeId` VARCHAR(191) NULL,

    INDEX `po_lines_poId_idx`(`poId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `warehouses` (
    `id` VARCHAR(191) NOT NULL,
    `projectId` VARCHAR(191) NULL,
    `name` VARCHAR(191) NOT NULL,
    `location` VARCHAR(191) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `warehouses_projectId_idx`(`projectId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `stock_items` (
    `id` VARCHAR(191) NOT NULL,
    `sku` VARCHAR(191) NOT NULL,
    `description` VARCHAR(191) NOT NULL,
    `uom` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `stock_items_sku_key`(`sku`),
    INDEX `stock_items_sku_idx`(`sku`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `stock_balances` (
    `id` VARCHAR(191) NOT NULL,
    `warehouseId` VARCHAR(191) NOT NULL,
    `itemId` VARCHAR(191) NOT NULL,
    `qtyOnHand` DOUBLE NOT NULL DEFAULT 0,
    `reservedQty` DOUBLE NOT NULL DEFAULT 0,
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `stock_balances_warehouseId_idx`(`warehouseId`),
    INDEX `stock_balances_itemId_idx`(`itemId`),
    UNIQUE INDEX `stock_balances_warehouseId_itemId_key`(`warehouseId`, `itemId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `grns` (
    `id` VARCHAR(191) NOT NULL,
    `grnNo` VARCHAR(191) NOT NULL,
    `poId` VARCHAR(191) NULL,
    `warehouseId` VARCHAR(191) NOT NULL,
    `receivedBy` VARCHAR(191) NULL,
    `receivedAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `grns_grnNo_key`(`grnNo`),
    INDEX `grns_grnNo_idx`(`grnNo`),
    INDEX `grns_warehouseId_idx`(`warehouseId`),
    INDEX `grns_poId_idx`(`poId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `grn_lines` (
    `id` VARCHAR(191) NOT NULL,
    `grnId` VARCHAR(191) NOT NULL,
    `itemId` VARCHAR(191) NULL,
    `description` VARCHAR(191) NOT NULL,
    `qty` DOUBLE NOT NULL,
    `unitPrice` DOUBLE NOT NULL,

    INDEX `grn_lines_grnId_idx`(`grnId`),
    INDEX `grn_lines_itemId_idx`(`itemId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `material_issues` (
    `id` VARCHAR(191) NOT NULL,
    `issueNo` VARCHAR(191) NOT NULL,
    `warehouseId` VARCHAR(191) NOT NULL,
    `projectId` VARCHAR(191) NULL,
    `wbsId` VARCHAR(191) NULL,
    `issuedBy` VARCHAR(191) NULL,
    `issuedAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `material_issues_issueNo_key`(`issueNo`),
    INDEX `material_issues_issueNo_idx`(`issueNo`),
    INDEX `material_issues_warehouseId_idx`(`warehouseId`),
    INDEX `material_issues_projectId_idx`(`projectId`),
    INDEX `material_issues_wbsId_idx`(`wbsId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `material_issue_lines` (
    `id` VARCHAR(191) NOT NULL,
    `issueId` VARCHAR(191) NOT NULL,
    `itemId` VARCHAR(191) NULL,
    `qty` DOUBLE NOT NULL,
    `costCodeId` VARCHAR(191) NULL,

    INDEX `material_issue_lines_issueId_idx`(`issueId`),
    INDEX `material_issue_lines_itemId_idx`(`itemId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `job_cost_ledger` (
    `id` VARCHAR(191) NOT NULL,
    `projectId` VARCHAR(191) NULL,
    `wbsId` VARCHAR(191) NULL,
    `costCodeId` VARCHAR(191) NULL,
    `docType` VARCHAR(191) NOT NULL,
    `docId` VARCHAR(191) NOT NULL,
    `debit` DOUBLE NOT NULL DEFAULT 0,
    `credit` DOUBLE NOT NULL DEFAULT 0,
    `memo` VARCHAR(191) NULL,
    `postedAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `job_cost_ledger_projectId_idx`(`projectId`),
    INDEX `job_cost_ledger_wbsId_idx`(`wbsId`),
    INDEX `job_cost_ledger_costCodeId_idx`(`costCodeId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `wbs_nodes` ADD CONSTRAINT `wbs_nodes_projectId_fkey` FOREIGN KEY (`projectId`) REFERENCES `projects`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `boq_items` ADD CONSTRAINT `boq_items_projectId_fkey` FOREIGN KEY (`projectId`) REFERENCES `projects`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `boq_items` ADD CONSTRAINT `boq_items_wbsId_fkey` FOREIGN KEY (`wbsId`) REFERENCES `wbs_nodes`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `material_requests` ADD CONSTRAINT `material_requests_projectId_fkey` FOREIGN KEY (`projectId`) REFERENCES `projects`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `material_requests` ADD CONSTRAINT `material_requests_wbsId_fkey` FOREIGN KEY (`wbsId`) REFERENCES `wbs_nodes`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `mr_lines` ADD CONSTRAINT `mr_lines_mrId_fkey` FOREIGN KEY (`mrId`) REFERENCES `material_requests`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `purchase_orders` ADD CONSTRAINT `purchase_orders_projectId_fkey` FOREIGN KEY (`projectId`) REFERENCES `projects`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `po_lines` ADD CONSTRAINT `po_lines_poId_fkey` FOREIGN KEY (`poId`) REFERENCES `purchase_orders`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `warehouses` ADD CONSTRAINT `warehouses_projectId_fkey` FOREIGN KEY (`projectId`) REFERENCES `projects`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `stock_balances` ADD CONSTRAINT `stock_balances_warehouseId_fkey` FOREIGN KEY (`warehouseId`) REFERENCES `warehouses`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `stock_balances` ADD CONSTRAINT `stock_balances_itemId_fkey` FOREIGN KEY (`itemId`) REFERENCES `stock_items`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `grns` ADD CONSTRAINT `grns_poId_fkey` FOREIGN KEY (`poId`) REFERENCES `purchase_orders`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `grns` ADD CONSTRAINT `grns_warehouseId_fkey` FOREIGN KEY (`warehouseId`) REFERENCES `warehouses`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `grn_lines` ADD CONSTRAINT `grn_lines_grnId_fkey` FOREIGN KEY (`grnId`) REFERENCES `grns`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `grn_lines` ADD CONSTRAINT `grn_lines_itemId_fkey` FOREIGN KEY (`itemId`) REFERENCES `stock_items`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `material_issues` ADD CONSTRAINT `material_issues_warehouseId_fkey` FOREIGN KEY (`warehouseId`) REFERENCES `warehouses`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `material_issues` ADD CONSTRAINT `material_issues_projectId_fkey` FOREIGN KEY (`projectId`) REFERENCES `projects`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `material_issues` ADD CONSTRAINT `material_issues_wbsId_fkey` FOREIGN KEY (`wbsId`) REFERENCES `wbs_nodes`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `material_issue_lines` ADD CONSTRAINT `material_issue_lines_issueId_fkey` FOREIGN KEY (`issueId`) REFERENCES `material_issues`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `material_issue_lines` ADD CONSTRAINT `material_issue_lines_itemId_fkey` FOREIGN KEY (`itemId`) REFERENCES `stock_items`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_cost_ledger` ADD CONSTRAINT `job_cost_ledger_projectId_fkey` FOREIGN KEY (`projectId`) REFERENCES `projects`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_cost_ledger` ADD CONSTRAINT `job_cost_ledger_wbsId_fkey` FOREIGN KEY (`wbsId`) REFERENCES `wbs_nodes`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;
