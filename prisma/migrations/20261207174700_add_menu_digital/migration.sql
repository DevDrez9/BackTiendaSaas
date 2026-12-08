-- AlterTable
ALTER TABLE `Categoria` ADD COLUMN `orden` INTEGER NOT NULL DEFAULT 0;

-- AlterTable
ALTER TABLE `Plan` ADD COLUMN `descripcionMenu` VARCHAR(191) NULL,
    ADD COLUMN `precioMensualMenu` DECIMAL(65, 30) NOT NULL DEFAULT 0;

-- AlterTable
ALTER TABLE `Producto` ADD COLUMN `controlarStock` BOOLEAN NOT NULL DEFAULT true,
    ADD COLUMN `disponible` BOOLEAN NOT NULL DEFAULT true,
    ADD COLUMN `etiquetas` JSON NULL,
    ADD COLUMN `opciones` JSON NULL,
    ADD COLUMN `orden` INTEGER NOT NULL DEFAULT 0;

-- AlterTable
ALTER TABLE `Tienda` ADD COLUMN `aceptaDelivery` BOOLEAN NOT NULL DEFAULT true,
    ADD COLUMN `aceptaMesa` BOOLEAN NOT NULL DEFAULT true,
    ADD COLUMN `aceptaParaLlevar` BOOLEAN NOT NULL DEFAULT true,
    ADD COLUMN `cerradoTemporalmente` BOOLEAN NOT NULL DEFAULT false,
    ADD COLUMN `horaApertura` VARCHAR(191) NULL,
    ADD COLUMN `horaCierre` VARCHAR(191) NULL,
    ADD COLUMN `tipo` ENUM('CATALOGO', 'MENU_DIGITAL') NOT NULL DEFAULT 'CATALOGO';

-- AlterTable
ALTER TABLE `Venta` ADD COLUMN `notas` TEXT NULL,
    ADD COLUMN `numeroMesa` VARCHAR(191) NULL,
    ADD COLUMN `tipoServicio` ENUM('MESA', 'PARA_LLEVAR', 'DELIVERY') NULL;

-- AlterTable
ALTER TABLE `VentaItem` ADD COLUMN `notas` VARCHAR(191) NULL,
    ADD COLUMN `opcionesSeleccionadas` JSON NULL;
