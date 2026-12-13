cd "/mnt/c/Users/gabyc/OneDrive/Escritorio/proyec_fotog_bases"
mkdir -p bd

cat << 'EOF' > bd/01_crear_tablas_estudio_fotografico.sql
CREATE DATABASE IF NOT EXISTS estudio_fotografico_bd2
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE estudio_fotografico_bd2;

CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    rol ENUM('ADMIN', 'FOTOGRAFO', 'RECEPCIONISTA') NOT NULL DEFAULT 'RECEPCIONISTA',
    activo TINYINT(1) NOT NULL DEFAULT 1,
    fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    email VARCHAR(120),
    notas TEXT,
    fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE paquetes (
    id_paquete INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    categoria VARCHAR(50) NOT NULL,
    duracion_horas DECIMAL(4,1) NOT NULL,
    num_fotos_digitales INT NOT NULL DEFAULT 0,
    precio_base DECIMAL(10,2) NOT NULL,
    activo TINYINT(1) NOT NULL DEFAULT 1,
    CONSTRAINT chk_paquete_precio CHECK (precio_base >= 0),
    CONSTRAINT chk_paquete_duracion CHECK (duracion_horas > 0)
);

CREATE TABLE servicios_extra (
    id_extra INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(120) NOT NULL UNIQUE,
    costo_unitario DECIMAL(10,2) NOT NULL,
    activo TINYINT(1) NOT NULL DEFAULT 1,
    CONSTRAINT chk_extra_costo CHECK (costo_unitario >= 0)
);

CREATE TABLE reservas (
    id_reserva INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_paquete INT NOT NULL,
    id_usuario_fotografo INT NOT NULL,
    fecha_sesion DATE NOT NULL,
    hora_inicio TIME NOT NULL,
    locacion VARCHAR(160) NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    saldo_pendiente DECIMAL(10,2) NOT NULL,
    estado_pago ENUM('PENDIENTE', 'ANTICIPO', 'PAGADO') NOT NULL DEFAULT 'PENDIENTE',
    estado_produccion ENUM('SOLICITADA', 'AGENDADA', 'REALIZADA', 'EN_EDICION', 'ENTREGADA', 'CANCELADA') NOT NULL DEFAULT 'AGENDADA',
    observaciones TEXT,
    fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_reserva_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    CONSTRAINT fk_reserva_paquete FOREIGN KEY (id_paquete) REFERENCES paquetes(id_paquete),
    CONSTRAINT fk_reserva_fotografo FOREIGN KEY (id_usuario_fotografo) REFERENCES usuarios(id_usuario),
    CONSTRAINT chk_reserva_total CHECK (total >= 0),
    CONSTRAINT chk_reserva_saldo CHECK (saldo_pendiente >= 0)
);

CREATE TABLE reserva_extras (
    id_reserva INT NOT NULL,
    id_extra INT NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    subtotal DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_reserva, id_extra),
    CONSTRAINT fk_re_reserva FOREIGN KEY (id_reserva) REFERENCES reservas(id_reserva) ON DELETE CASCADE,
    CONSTRAINT fk_re_extra FOREIGN KEY (id_extra) REFERENCES servicios_extra(id_extra),
    CONSTRAINT chk_re_cantidad CHECK (cantidad > 0),
    CONSTRAINT chk_re_subtotal CHECK (subtotal >= 0)
);

CREATE TABLE pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_reserva INT NOT NULL,
    id_usuario_registro INT NOT NULL,
    fecha_pago DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    monto DECIMAL(10,2) NOT NULL,
    tipo_pago ENUM('ANTICIPO', 'ABONO', 'LIQUIDACION') NOT NULL,
    metodo_pago ENUM('EFECTIVO', 'TRANSFERENCIA', 'TARJETA') NOT NULL,
    CONSTRAINT fk_pago_reserva FOREIGN KEY (id_reserva) REFERENCES reservas(id_reserva),
    CONSTRAINT fk_pago_usuario FOREIGN KEY (id_usuario_registro) REFERENCES usuarios(id_usuario),
    CONSTRAINT chk_pago_monto CHECK (monto > 0)
);

CREATE INDEX idx_reservas_fecha_hora ON reservas(fecha_sesion, hora_inicio);
CREATE INDEX idx_pagos_reserva ON pagos(id_reserva);
EOF