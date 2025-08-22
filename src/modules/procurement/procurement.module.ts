import { Module } from '@nestjs/common';
import { PrismaService } from '../../core/infrastructure/prisma.service';
import { ProcurementService } from './application/services/procurement.service';
import { ProcurementRepository } from './infrastructure/procurement.repository';
import { ProcurementController } from './presentation/controllers/procurement.controller';

@Module({
  controllers: [ProcurementController],
  providers: [ProcurementService, ProcurementRepository, PrismaService],
  exports: [ProcurementService],
})
export class ProcurementModule {}
