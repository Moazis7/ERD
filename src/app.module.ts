// src/app.module.ts
import { Module } from '@nestjs/common';
import { PrismaService } from './core/infrastructure/prisma.service';
import { ProjectsModule } from './modules/projects/projects.module';
import { ProcurementModule } from './modules/procurement/procurement.module';
import { StoresModule } from './modules/stores/stores.module';

@Module({
  imports: [
    ProjectsModule,
    ProcurementModule,
    StoresModule,
  ],
  providers: [PrismaService],
})
export class AppModule {}
