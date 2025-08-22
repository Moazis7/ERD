import { Injectable } from '@nestjs/common';
import { PrismaService } from '../../../core/infrastructure/prisma.service';

@Injectable()
export class StoresRepository {
  constructor(private prisma: PrismaService) {}

  async createWarehouse(payload: { name: string; projectId?: string; location?: string }) {
    return this.prisma.warehouse.create({ data: payload });
  }

  async createGrn(payload: { poId?: string; warehouseId: string; receivedBy?: string; lines: { description: string; qty: number; unitPrice: number; itemId?: string }[] }) {
    const grnNo = `GRN-${Date.now()}`;
    const grn = await this.prisma.grn.create({
      data: {
        grnNo,
        poId: payload.poId,
        warehouseId: payload.warehouseId,
        receivedBy: payload.receivedBy,
        lines: { create: payload.lines.map(l => ({ description: l.description, qty: l.qty, unitPrice: l.unitPrice, itemId: l.itemId })) },
      },
      include: { lines: true },
    });

    // update stock balances (simple increment)
    for (const ln of payload.lines) {
      if (!ln.itemId) continue;
      const existing = await this.prisma.stockBalance.findFirst({ where: { warehouseId: payload.warehouseId, itemId: ln.itemId } });
      if (existing) {
        await this.prisma.stockBalance.update({ where: { id: existing.id }, data: { qtyOnHand: existing.qtyOnHand + ln.qty } });
      } else {
        await this.prisma.stockBalance.create({ data: { warehouseId: payload.warehouseId, itemId: ln.itemId, qtyOnHand: ln.qty, reservedQty: 0 } });
      }
    }

    return grn;
  }

  async issueMaterial(payload: { warehouseId: string; projectId?: string; wbsId?: string; lines: { itemId?: string; qty: number; costCodeId?: string }[] }) {
    const issueNo = `ISSUE-${Date.now()}`;
    const issue = await this.prisma.materialIssue.create({
      data: {
        issueNo,
        warehouseId: payload.warehouseId,
        projectId: payload.projectId,
        wbsId: payload.wbsId,
        lines: { create: payload.lines.map(l => ({ itemId: l.itemId, qty: l.qty, costCodeId: l.costCodeId })) },
      },
      include: { lines: true },
    });

    // decrement stock (simple)
    for (const ln of payload.lines) {
      if (!ln.itemId) continue;
      const existing = await this.prisma.stockBalance.findFirst({ where: { warehouseId: payload.warehouseId, itemId: ln.itemId } });
      if (!existing || existing.qtyOnHand < ln.qty) {
        throw new Error(`Insufficient stock for item ${ln.itemId}`);
      }
      await this.prisma.stockBalance.update({ where: { id: existing.id }, data: { qtyOnHand: existing.qtyOnHand - ln.qty } });
    }

    return issue;
  }
}
