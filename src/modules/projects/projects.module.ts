import { Module } from '@nestjs/common';
import { ProjectService } from './application/services/project.service';
import { ProjectRepository } from './infrastructure/project.repository';
import { ProjectController } from './presentation/controllers/project.controller';
import { PrismaService } from '../../core/infrastructure/prisma.service';

@Module({
  controllers: [ProjectController],
  providers: [ProjectService, ProjectRepository, PrismaService],
  exports: [ProjectService],
})
export class ProjectsModule {}
