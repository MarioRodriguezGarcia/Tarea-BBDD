DROP DATABASE IF EXISTS piso;
CREATE DATABASE piso CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE piso;

CREATE TABLE usuarios (
    idusuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(15)
) ENGINE=InnoDB;

CREATE TABLE zonas (
    idzona INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE tareas (
    idtarea INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    frecuencia ENUM('Diaria', 'Semanal') NOT NULL,
    idzona INT NOT NULL,
    CONSTRAINT fktareazona FOREIGN KEY (idzona) REFERENCES zonas(idzona) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE asignaciones (
    idasignacion INT AUTO_INCREMENT PRIMARY KEY,
    idusuario INT NOT NULL,
    idtarea INT NOT NULL,
    fechaasignada DATE NOT NULL,
    completada TINYINT(1) NOT NULL DEFAULT 0,
    CONSTRAINT fkasigusuario FOREIGN KEY (idusuario) REFERENCES usuarios(idusuario) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fkasigtarea FOREIGN KEY (idtarea) REFERENCES tareas(idtarea) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT uqusuariotareafecha UNIQUE (idusuario, idtarea, fechaasignada)
) ENGINE=InnoDB;

CREATE TABLE listacompra (
    idarticulo INT AUTO_INCREMENT PRIMARY KEY,
    nombrearticulo VARCHAR(100) NOT NULL,
    unidades INT UNSIGNED NOT NULL DEFAULT 1,
    comprado TINYINT(1) NOT NULL DEFAULT 0,
    fechaagregado TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    idusuarioanade INT NULL,
    CONSTRAINT fkcomprausuario FOREIGN KEY (idusuarioanade) REFERENCES usuarios(idusuario) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO usuarios (nombre, apellidos, email) VALUES 
('Ana', 'García López', 'ana@piso.com'),
('Carlos', 'Martínez Ruiz', 'carlos@piso.com'),
('Elena', 'Sánchez Gómez', 'elena@piso.com'),
('David', 'Fernández Díaz', 'david@piso.com');

INSERT INTO zonas (nombre, descripcion) VALUES 
('Cocina', 'Zona de preparado de alimentos y electrodomésticos'),
('Baño', 'Aseo principal compartido'),
('Salón', 'Zona común de descanso y comedor'),
('Pasillo', 'Zona de paso y entrada del piso');

INSERT INTO tareas (nombre, frecuencia, idzona) VALUES 
('Fregar los platos', 'Diaria', 1),
('Sacar la basura', 'Diaria', 1),
('Barrer y fregar el suelo', 'Diaria', 4),
('Limpiar el baño', 'Semanal', 2),
('Aspirar el salón', 'Semanal', 3),
('Limpiar la nevera', 'Semanal', 1);

INSERT INTO listacompra (nombrearticulo, unidades, idusuarioanade) VALUES 
('Estropajos', 3, 1),
('Bolsas de basura', 1, 2),
('Lavavajillas', 2, 1),
('Papel higiénico', 12, 3);
