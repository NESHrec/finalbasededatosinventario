-- 3.1 Script DDL (Data Definition Language)

-- Eliminar tablas si existen para evitar errores de "relation already exists"
DROP TABLE IF EXISTS Movimiento;
DROP TABLE IF EXISTS Producto;
DROP TABLE IF EXISTS Proveedor;

-- Creación de la tabla de Proveedores
CREATE TABLE Proveedor (
    id_proveedor SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    contacto VARCHAR(100),
    telefono VARCHAR(20)
);

-- Creación de la tabla de Productos
CREATE TABLE Producto (
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    cantidad INTEGER NOT NULL DEFAULT 0,
    id_proveedor INTEGER REFERENCES Proveedor(id_proveedor)
);

-- Creación de la tabla de Movimientos
CREATE TABLE Movimiento (
    id_movimiento SERIAL PRIMARY KEY,
    id_producto INTEGER NOT NULL REFERENCES Producto(id_producto),
    tipo_movimiento VARCHAR(10) NOT NULL CHECK(tipo_movimiento IN ('entrada', 'salida')),
    cantidad INTEGER NOT NULL,
    fecha TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 3.2 Script DML (Data Manipulation Language)

-- Inserción de Proveedores
INSERT INTO Proveedor (nombre, contacto, telefono) VALUES
('Importaciones Globales S.A.', 'Juan Pérez', '555-1234'),
('Distribuidora Oriental', 'Li Wei', '555-5678'),
('Tech Supplies Ltd.', 'Susan Jones', '555-9012');

-- Inserción de Productos
-- Asignamos los proveedores a los productos
INSERT INTO Producto (nombre, descripcion, cantidad, id_proveedor) VALUES
('Laptop Modelo X', 'Laptop de 15 pulgadas, 16GB RAM, 512GB SSD', 50, 1),
('Mouse Inalámbrico', 'Mouse óptico con 3 botones', 200, 2),
('Teclado Mecánico', 'Teclado con switches Cherry MX', 100, 1),
('Monitor 27"', 'Monitor 4K UHD', 75, 3),
('Webcam HD', 'Webcam 1080p con micrófono', 150, 2);

-- Inserción de Movimientos
-- Entradas por compra
INSERT INTO Movimiento (id_producto, tipo_movimiento, cantidad) VALUES
(1, 'entrada', 50),
(2, 'entrada', 200),
(3, 'entrada', 100),
(4, 'entrada', 75),
(5, 'entrada', 150);

-- Salidas por venta
INSERT INTO Movimiento (id_producto, tipo_movimiento, cantidad) VALUES
(1, 'salida', 10),
(2, 'salida', 50),
(3, 'salida', 20),
(4, 'salida', 15),
(5, 'salida', 30);
