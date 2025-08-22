import { Controller, Post, Body, Get, Param, Put, Delete } from '@nestjs/common';
import { ProjectService } from '../../application/services/project.service';
import { CreateProjectDto } from '../dto/create-project.dto';

@Controller('projects')
export class ProjectController {
  constructor(private readonly service: ProjectService) {}

  @Post()
  create(@Body() dto: CreateProjectDto) {
    return this.service.createProject(dto);
  }

  @Get()
  list() {
    return this.service.listProjects();
  }

  @Get(':id')
  get(@Param('id') id: string) {
    return this.service.getProjectById(id);
  }

  @Put(':id')
  update(@Param('id') id: string, @Body() dto: Partial<CreateProjectDto>) {
    return this.service.updateProject(id, dto);
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.service.deleteProject(id);
  }
}
