-- 1. Crear base de datos y seleccionarla
CREATE DATABASE IF NOT EXISTS piso;
USE piso;

-- 2. Tabla de Usuarios (los 4 estudiantes que viven en el piso)
CREATE TABLE usuarios (
    idusuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(15)
) ENGINE=InnoDB;

-- 3. Tabla de Zonas (cocina, baño, salón y pasillo)
CREATE TABLE zonas (
    idzona INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion VARCHAR(255)
) ENGINE=InnoDB;

-- 4. Tabla de Tareas (cada tarea pertenece a una única zona)
CREATE TABLE tareas (
    idtarea INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    frecuencia ENUM('Diaria', 'Semanal') NOT NULL,
    idzona INT NOT NULL,
    CONSTRAINT fktareazona FOREIGN KEY (idzona) REFERENCES zonas(idzona) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 5. Tabla Intermedia: Asignación / Responsables
CREATE TABLE asignaciones (
    idasignacion INT AUTO_INCREMENT PRIMARY KEY,
    idusuario INT NOT NULL,
    idtarea INT NOT NULL,
    fechaasignada DATE NOT NULL,
    completada BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fkasigusuario FOREIGN KEY (idusuario) REFERENCES usuarios(idusuario) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fkasigtarea FOREIGN KEY (idtarea) REFERENCES tareas(idtarea) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT uqusuariotareafecha UNIQUE (idusuario, idtarea, fechaasignada)
) ENGINE=InnoDB;

-- 6. Tabla de Lista de la Compra
CREATE TABLE listacompra (
    idarticulo INT AUTO_INCREMENT PRIMARY KEY,
    nombrearticulo VARCHAR(100) NOT NULL,
    unidades INT NOT NULL DEFAULT 1,
    comprado BOOLEAN NOT NULL DEFAULT FALSE,
    fechaagregado DATETIME DEFAULT CURRENT_TIMESTAMP,
    idusuarioanade INT NULL,
    CONSTRAINT chkunidadespositivas CHECK (unidades > 0),
    CONSTRAINT fkcomprausuario FOREIGN KEY (idusuarioanade) REFERENCES usuarios(idusuario) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Insertar los 4 usuarios del piso
INSERT INTO usuarios (nombre, apellidos, email) VALUES 
('Ana', 'García López', 'ana@piso.com'), 
('Carlos', 'Martínez Ruiz', 'carlos@piso.com'), 
('Elena', 'Sánchez Gómez', 'elena@piso.com'), 
('David', 'Fernández Díaz', 'david@piso.com');

-- Insertar las 4 zonas del piso
INSERT INTO zonas (nombre, descripcion) VALUES 
('Cocina', 'Zona de preparado de alimentos y electrodomésticos'), 
('Baño', 'Aseo principal compartido'), 
('Salón', 'Zona común de descanso y comedor'), 
('Pasillo', 'Zona de paso y entrada del piso');

-- Insertar las tareas y vincularlas a su zona correspondiente
-- (1: Cocina, 2: Baño, 3: Salón, 4: Pasillo)
INSERT INTO tareas (nombre, frecuencia, idzona) VALUES 
('Fregar los platos', 'Diaria', 1), 
('Sacar la basura', 'Diaria', 1), 
('Barrer y fregar el suelo', 'Diaria', 4), 
('Limpiar el baño', 'Semanal', 2), 
('Aspirar el salón', 'Semanal', 3), 
('Limpiar la nevera', 'Semanal', 1);

-- Insertar algunos artículos de ejemplo en la lista de la compra
INSERT INTO listacompra (nombrearticulo, unidades, idusuarioanade) VALUES 
('Estropajos', 3, 1), 
('Bolsas de basura', 1, 2), 
('Lavavajillas', 2, 1), 
('Papel higiénico', 12, 3);
