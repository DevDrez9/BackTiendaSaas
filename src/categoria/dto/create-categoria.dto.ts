import { IsString, IsOptional, IsNumber, IsInt } from 'class-validator';

export class CreateCategoriaDto {
  @IsString()
  nombre: string;

  @IsString()
  @IsOptional()
  descripcion?: string;

  @IsInt()
  @IsOptional()
  orden?: number;

  @IsNumber()
  tiendaId: number;
}
