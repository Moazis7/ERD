// src/procurement/presentation/dto/create-mr.dto.ts
export class CreateMrDto {
  projectId?: string;
  wbsId?: string;
  requestedBy?: string;
  lines: MrLineDto[];
}

export class MrLineDto {
  description: string;
  qty: number;
  uom: string;
  costCodeId?: string;
}

export class CreatePoDto {
  supplier: string;
  projectId?: string;
  lines: PoLineDto[];
}

export class PoLineDto {
  description: string;
  qty: number;
  unitPrice: number;
  costCodeId?: string;
}