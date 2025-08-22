// src/procurement/presentation/procurement.controller.ts
import { 
  Controller, 
  Post, 
  Get, 
  Patch, 
  Body, 
  Param, 
  ParseUUIDPipe 
} from '@nestjs/common';
import { ProcurementService } from '../../application/services/procurement.service';
import { CreateMrDto, CreatePoDto } from '../../presentation/dto/create-mr.dto';

@Controller('procurement')
export class ProcurementController {
  constructor(private readonly procurementService: ProcurementService) {}

  @Post('material-requests')
  async createMaterialRequest(@Body() dto: CreateMrDto) {
    return await this.procurementService.createMaterialRequest(dto);
  }

  @Post('purchase-orders')
  async createPurchaseOrder(@Body() dto: CreatePoDto) {
    return await this.procurementService.createPurchaseOrder(dto);
  }

  @Get('material-requests/:id')
  async getMaterialRequest(@Param('id', ParseUUIDPipe) id: string) {
    return await this.procurementService.getMaterialRequest(id);
  }

  @Get('purchase-orders/:id')
  async getPurchaseOrder(@Param('id', ParseUUIDPipe) id: string) {
    return await this.procurementService.getPurchaseOrder(id);
  }

  @Patch('material-requests/:id/approve')
  async approveMaterialRequest(@Param('id', ParseUUIDPipe) id: string) {
    return await this.procurementService.approveMaterialRequest(id);
  }

  @Patch('material-requests/:id/reject')
  async rejectMaterialRequest(@Param('id', ParseUUIDPipe) id: string) {
    return await this.procurementService.rejectMaterialRequest(id);
  }

  @Patch('purchase-orders/:id/close')
  async closePurchaseOrder(@Param('id', ParseUUIDPipe) id: string) {
    return await this.procurementService.closePurchaseOrder(id);
  }

  @Get('projects/:projectId/material-requests')
  async getProjectMaterialRequests(@Param('projectId', ParseUUIDPipe) projectId: string) {
    return await this.procurementService.getProjectMaterialRequests(projectId);
  }

  @Get('projects/:projectId/purchase-orders')
  async getProjectPurchaseOrders(@Param('projectId', ParseUUIDPipe) projectId: string) {
    return await this.procurementService.getProjectPurchaseOrders(projectId);
  }
}