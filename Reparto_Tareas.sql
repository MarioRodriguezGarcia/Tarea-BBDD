-- ============================================================================
-- PROYECTO: Gestión de un piso de estudiantes (1º DAW)
-- SGBD: MySQL / MariaDB
-- ============================================================================

-- 1. Creación y selección de la base de datos
DROP DATABASE IF EXISTS piso_estudiantes;
CREATE DATABASE piso_estudiantes CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE piso_estudiantes;

-- 2. Tabla de Personas (los 4 estudiantes que viven en el piso)
CREATE TABLE personas (
    idPersona INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(15)
) ENGINE=InnoDB;

-- 3. Tabla de Zonas (cocina, baño, salón, pasillo)
CREATE TABLE zonas (
    id_zona INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion VARCHAR(255)
) ENGINE=InnoDB;

-- 4. Tabla de Tareas (cada tarea pertenece a una única zona)
CREATE TABLE tareas (
    id_tarea INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    frecuencia ENUM('Diaria', 'Semanal') NOT NULL,
    id_zona INT NOT NULL,
    CONSTRAINT fk_tarea_zona 
        FOREIGN KEY (id_zona) REFERENCES zonas(id_zona) 
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 5. Tabla Intermedia: Asignación / Responsables (Relación N:M con fechas)
-- Permite asignar una tarea a una o varias personas en fechas concretas
CREATE TABLE asignaciones (
    id_asignacion INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    id_tarea INT NOT NULL,
    fecha_asignada DATE NOT NULL,
    completada BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_asig_persona 
        FOREIGN KEY (id_persona) REFERENCES personas(id_persona) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_asig_tarea 
        FOREIGN KEY (id_tarea) REFERENCES tareas(id_tarea) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    -- Evita asignar exactamente la misma tarea a la misma persona el mismo día dos veces
    CONSTRAINT uq_persona_tarea_fecha UNIQUE (id_persona, id_tarea, fecha_asignada)
) ENGINE=InnoDB;

-- 6. Tabla de Lista de la Compra (añadir, borrar al comprar y modificar unidades)
CREATE TABLE lista_compra (
    id_articulo INT AUTO_INCREMENT PRIMARY KEY,
    nombre_articulo VARCHAR(100) NOT NULL,
    unidades INT NOT NULL DEFAULT 1,
    comprado BOOLEAN NOT NULL DEFAULT FALSE,
    fecha_agregado DATETIME DEFAULT CURRENT_TIMESTAMP,
    id_persona_anade INT NULL,
    CONSTRAINT chk_unidades_positivas CHECK (unidades > 0),
    CONSTRAINT fk_compra_persona 
        FOREIGN KEY (id_persona_anade) REFERENCES personas(id_persona) 
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ============================================================================
-- INSERCIÓN DE DATOS INICIALES DEL ENUNCIADO
-- ============================================================================

-- Insertar las 4 personas del piso
INSERT INTO personas (nombre, apellidos, email) VALUES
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
INSERT INTO tareas (nombre, frecuencia, id_zona) VALUES
('Fregar los platos', 'Diaria', 1),
('Sacar la basura', 'Diaria', 1),
('Barrer y fregar el suelo', 'Diaria', 4),
('Limpiar el baño', 'Semanal', 2),
('Aspirar el salón', 'Semanal', 3),
('Limpiar la nevera', 'Semanal', 1);

-- Insertar algunos artículos de ejemplo en la lista de la compra
INSERT INTO lista_compra (nombre_articulo, unidades, id_persona_anade) VALUES
('Estropajos', 3, 1),
('Bolsas de basura', 1, 2),
('Lavavajillas', 2, 1),
('Papel higiénico', 12, 3);
