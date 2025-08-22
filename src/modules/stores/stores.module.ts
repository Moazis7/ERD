import { Module } from '@nestjs/common';
import { PrismaService } from '../../core/infrastructure/prisma.service';
import { StoresService } from './application/services/stores.service';
import { StoresRepository } from './infrastructure/stores.repository';
import { StoresController } from './presentation/controllers/stores.controller';

@Module({
  controllers: [StoresController],
  providers: [StoresService, StoresRepository, PrismaService],
  exports: [StoresService],
})
export class StoresModule {}
