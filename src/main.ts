import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import { ValidationPipe } from '@nestjs/common';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);

  app.setGlobalPrefix('api/v2'); // Establecer el prefijo global de la API a 'api/v2'

  // Configurar pipes de validación globales
  app.useGlobalPipes(
    new ValidationPipe({
      whitelist: true, // Eliminar propiedades no definidas en los DTOs
      forbidNonWhitelisted: true, // Lanzar un error si hay propiedades no permitidas
      transform: true, // Habilitar la transformación automática de tipos
      transformOptions: {
        enableImplicitConversion: true, // Permitir la conversión implícita de tipos
      },
    }),
  );

  await app.listen(process.env.PORT ?? 3000);
}
bootstrap();
