// src/procurement/application/procurement.service.ts
import { Injectable, NotFoundException } from '@nestjs/common';
import { ProcurementRepository } from '../../infrastructure/procurement.repository';
import { CreateMrDto, CreatePoDto } from '../../presentation/dto/create-mr.dto';
import { 
  MaterialRequestStatus, 
  PurchaseOrderStatus 
} from '@prisma/client';

@Injectable()
export class ProcurementService {
  constructor(private readonly procurementRepository: ProcurementRepository) {}

  async createMaterialRequest(dto: CreateMrDto) {
    // يمكن إضافة validation إضافي هنا
    return await this.procurementRepository.createMR(dto);
  }

  async createPurchaseOrder(dto: CreatePoDto) {
    // يمكن إضافة validation إضافي هنا
    return await this.procurementRepository.createPO(dto);
  }

  async getMaterialRequest(id: string) {
    const mr = await this.procurementRepository.findMRById(id);
    if (!mr) {
      throw new NotFoundException('Material request not found');
    }
    return mr;
  }

  async getPurchaseOrder(id: string) {
    const po = await this.procurementRepository.findPOById(id);
    if (!po) {
      throw new NotFoundException('Purchase order not found');
    }
    return po;
  }

  async approveMaterialRequest(id: string) {
    const mr = await this.getMaterialRequest(id);
    return await this.procurementRepository.updateMRStatus(
      id, 
      MaterialRequestStatus.APPROVED
    );
  }

  async rejectMaterialRequest(id: string) {
    const mr = await this.getMaterialRequest(id);
    return await this.procurementRepository.updateMRStatus(
      id, 
      MaterialRequestStatus.REJECTED
    );
  }

  async closePurchaseOrder(id: string) {
    const po = await this.getPurchaseOrder(id);
    return await this.procurementRepository.updatePOStatus(
      id, 
      PurchaseOrderStatus.CLOSED
    );
  }

  async getProjectMaterialRequests(projectId: string) {
    return await this.procurementRepository.listMRsByProject(projectId);
  }

  async getProjectPurchaseOrders(projectId: string) {
    return await this.procurementRepository.listPOsByProject(projectId);
  }
}
