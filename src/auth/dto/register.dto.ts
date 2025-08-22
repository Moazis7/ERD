// src/auth/dto/register.dto.ts
import { IsEmail, IsString, MinLength, IsIn } from 'class-validator';

export class RegisterDto {
  @IsEmail()
  email: string;

  @IsString()
  @MinLength(6)
  password: string;

  @IsIn(['ADMIN', 'USER', 'PROJECT_MANAGER', 'PROCUREMENT_OFFICER', 'WAREHOUSE_MANAGER'])
  role: string;
}