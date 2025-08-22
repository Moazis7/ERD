import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import { ValidationPipe } from '@nestjs/common';
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';
import chalk from 'chalk';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);
  app.useGlobalPipes(new ValidationPipe({ transform: true }));
  app.enableCors();

  // Swagger setup
  const config = new DocumentBuilder()
    .setTitle('ERP Backend')
    .setDescription('API for Construction Company ERP')
    .setVersion('1.0')
    .addBearerAuth()
    .build();

  const document = SwaggerModule.createDocument(app, config);
  SwaggerModule.setup('api', app, document);

  const port = 3000;
  await app.listen(port);

  // 🎨 Custom logs with icons
  console.log(chalk.green('🚀 Server is running!'));
  console.log(chalk.blue(`📡 Listening on: http://localhost:${port}`));
  console.log(chalk.yellow(`📖 Swagger docs: http://localhost:${port}/api`));
  console.log(chalk.cyan('🔒 Auth: Bearer Token enabled'));
  console.log(chalk.magenta('✅ ValidationPipe & CORS are enabled'));
}

bootstrap();
