import { Injectable } from '@nestjs/common';
import { StoresRepository } from '../../infrastructure/stores.repository';

@Injectable()
export class StoresService {
  constructor(private repo: StoresRepository) {}

  createWarehouse(payload: any) {
    return this.repo.createWarehouse(payload);
  }

  createGrn(payload: any) {
    return this.repo.createGrn(payload);
  }

  issueMaterial(payload: any) {
    return this.repo.issueMaterial(payload);
  }
}
