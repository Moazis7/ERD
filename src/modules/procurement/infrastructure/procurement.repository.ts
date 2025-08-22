// src/modules/procurement/infrastructure/procurement.repository.ts
import { Injectable } from '@nestjs/common';
import { PrismaService } from '../../../core/infrastructure/prisma.service';
import { 
  MaterialRequestStatus, 
  PurchaseOrderStatus 
} from '@prisma/client';
import { CreateMrDto, CreatePoDto } from '../presentation/dto/create-mr.dto';

@Injectable()
export class ProcurementRepository {
  constructor(private readonly prisma: PrismaService) {}

  async createMR(dto: CreateMrDto) {
    const mrNo = `MR-${Date.now()}-${Math.random().toString(36).substr(2, 9)}`;
    
    return await this.prisma.materialRequest.create({
      data: {
        mrNo,
        projectId: dto.projectId,
        wbsId: dto.wbsId,
        requestedBy: dto.requestedBy,
        status: MaterialRequestStatus.DRAFT,
        lines: {
          create: dto.lines.map((line) => ({
            description: line.description,
            qty: line.qty,
            uom: line.uom,
            costCodeId: line.costCodeId,
          })),
        },
      },
      include: { 
        lines: true,
        project: true,
        wbsNode: true // الاسم الصحيح حسب الـ schema
      },
    });
  }

  async createPO(dto: CreatePoDto) {
    const poNo = `PO-${Date.now()}-${Math.random().toString(36).substr(2, 9)}`;
    const total = dto.lines.reduce((sum, line) => sum + line.qty * line.unitPrice, 0);

    return await this.prisma.purchaseOrder.create({
      data: {
        poNo,
        supplier: dto.supplier,
        projectId: dto.projectId,
        total,
        status: PurchaseOrderStatus.ISSUED,
        lines: {
          create: dto.lines.map((line) => ({
            description: line.description,
            qty: line.qty,
            unitPrice: line.unitPrice,
            costCodeId: line.costCodeId,
          })),
        },
      },
      include: { 
        lines: true,
        project: true,
        Grn: true // الاسم الصحيح حسب الـ schema
      },
    });
  }

  async findMRById(id: string) {
    return await this.prisma.materialRequest.findUnique({
      where: { id },
      include: { 
        lines: true,
        project: true,
        wbsNode: true // الاسم الصحيح حسب الـ schema
      },
    });
  }

  async findPOById(id: string) {
    return await this.prisma.purchaseOrder.findUnique({
      where: { id },
      include: { 
        lines: true,
        project: true,
        Grn: {
          include: {
            lines: {
              include: {
                item: true
              }
            }
          }
        }
      },
    });
  }

  async updateMRStatus(id: string, status: MaterialRequestStatus) {
    return await this.prisma.materialRequest.update({
      where: { id },
      data: { status },
    });
  }

  async updatePOStatus(id: string, status: PurchaseOrderStatus) {
    return await this.prisma.purchaseOrder.update({
      where: { id },
      data: { status },
    });
  }

  async listMRsByProject(projectId: string) {
    return await this.prisma.materialRequest.findMany({
      where: { projectId },
      include: { 
        lines: true,
        project: true,
        wbsNode: true // الاسم الصحيح حسب الـ schema
      },
      orderBy: { createdAt: 'desc' },
    });
  }

  async listPOsByProject(projectId: string) {
    return await this.prisma.purchaseOrder.findMany({
      where: { projectId },
      include: { 
        lines: true,
        project: true,
        Grn: true // الاسم الصحيح حسب الـ schema
      },
      orderBy: { createdAt: 'desc' },
    });
  }

  // وظائف إضافية قد تحتاجها
  async approveMR(id: string) {
    return await this.updateMRStatus(id, MaterialRequestStatus.APPROVED);
  }

  async rejectMR(id: string) {
    return await this.updateMRStatus(id, MaterialRequestStatus.REJECTED);
  }

  async closeMR(id: string) {
    return await this.updateMRStatus(id, MaterialRequestStatus.CLOSED);
  }

  async receivePO(id: string) {
    return await this.updatePOStatus(id, PurchaseOrderStatus.RECEIVED);
  }

  async closePO(id: string) {
    return await this.updatePOStatus(id, PurchaseOrderStatus.CLOSED);
  }

  async getMRByMrNo(mrNo: string) {
    return await this.prisma.materialRequest.findUnique({
      where: { mrNo },
      include: { 
        lines: true,
        project: true,
        wbsNode: true
      },
    });
  }

  async getPOByPoNo(poNo: string) {
    return await this.prisma.purchaseOrder.findUnique({
      where: { poNo },
      include: { 
        lines: true,
        project: true,
        Grn: true
      },
    });
  }
}