import { Injectable, NotFoundException } from '@nestjs/common';
import { ProjectRepository } from '../../infrastructure/project.repository';
import { CreateProjectDto } from '../../presentation/dto/create-project.dto';

@Injectable()
export class ProjectService {
  constructor(private repo: ProjectRepository) {}

  async createProject(dto: CreateProjectDto) {
    const p = await this.repo.create(dto);
    return p;
  }

  async getProjectById(id: string) {
    const p = await this.repo.findById(id);
    if (!p) throw new NotFoundException('Project not found');
    return p;
  }

  async listProjects() {
    return this.repo.findAll();
  }

  async updateProject(id: string, payload: Partial<CreateProjectDto>) {
    return this.repo.update(id, payload);
  }

  async deleteProject(id: string) {
    return this.repo.delete(id);
  }
}
