import { Controller, Post, Body } from '@nestjs/common';
import { StoresService } from '../../application/services/stores.service';

@Controller('stores')
export class StoresController {
  constructor(private svc: StoresService) {}

  @Post('warehouses')
  createWarehouse(@Body() dto: any) {
    return this.svc.createWarehouse(dto);
  }

  @Post('grn')
  createGrn(@Body() dto: any) {
    return this.svc.createGrn(dto);
  }

  @Post('issue')
  issueMaterial(@Body() dto: any) {
    return this.svc.issueMaterial(dto);
  }
}
