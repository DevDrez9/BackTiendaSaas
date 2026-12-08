import { IsBoolean, IsEnum, IsOptional, IsString, MaxLength, MinLength } from 'class-validator';
import { TipoTienda } from '@prisma/client';

/**
 * Lo único que el DUEÑO puede editar de su tienda.
 * (plan, límites, activa, suscripción y dominio van por sus propios endpoints)
 */
export class UpdateMiTiendaDto {
  @IsOptional()
  @IsString()
  @MinLength(3)
  @MaxLength(80)
  nombre?: string;

  @IsOptional()
  @IsString()
  @MaxLength(500)
  descripcion?: string;

  @IsOptional()
  @IsString()
  @MaxLength(80)
  ciudad?: string;

  @IsOptional()
  @IsEnum(TipoTienda)
  tipo?: TipoTienda;

  @IsOptional()
  @IsBoolean()
  aceptaMesa?: boolean;

  @IsOptional()
  @IsBoolean()
  aceptaParaLlevar?: boolean;

  @IsOptional()
  @IsBoolean()
  aceptaDelivery?: boolean;

  @IsOptional()
  @IsString()
  @MaxLength(10)
  horaApertura?: string;

  @IsOptional()
  @IsString()
  @MaxLength(10)
  horaCierre?: string;

  @IsOptional()
  @IsBoolean()
  cerradoTemporalmente?: boolean;
}

export class CambiarDominioDto {
  @IsString()
  @MinLength(3)
  @MaxLength(60)
  dominio: string;
}
