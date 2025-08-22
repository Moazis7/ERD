import { Module } from '@nestjs/common';
import { AuthService } from './auth.service';
import { AuthController } from './auth.controller';
import { JwtModule } from '@nestjs/jwt';
import { PrismaService } from '../core/infrastructure/prisma.service';

@Module({
  imports: [
    JwtModule.register({
      secret: 'your_jwt_secret', // استبدل بـsecret من `.env`
      signOptions: { expiresIn: '1h' },
    }),
  ],
  controllers: [AuthController],
  providers: [AuthService, PrismaService],
})
export class AuthModule {}