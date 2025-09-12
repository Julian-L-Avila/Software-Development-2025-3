-- Desactiva temporalmente la revisión de claves foráneas para evitar errores al eliminar
SET FOREIGN_KEY_CHECKS=0;

-- ========= ELIMINAR TABLAS SI EXISTEN =========
DROP TABLE IF EXISTS empleados;
DROP TABLE IF EXISTS Local;
DROP TABLE IF EXISTS Tamaño;
DROP TABLE IF EXISTS Ingredientes;
DROP TABLE IF EXISTS Productos;
DROP TABLE IF EXISTS Venta_detalle;
DROP TABLE IF EXISTS Ventas;

-- Reactiva la revisión de claves foráneas
SET FOREIGN_KEY_CHECKS=1;

-- ========= Creación de la Tabla: empleados =========
CREATE TABLE empleados (
    ID_empleado BIGINT PRIMARY KEY,
    Nombre VARCHAR(50),
    Apellido VARCHAR(50),
    Telefono VARCHAR(20),
    Edad INT,
    Domicilio VARCHAR(255),
    ID_Gerente BIGINT
);

-- ========= Inserción de Datos: empleados =========
INSERT INTO empleados (ID_empleado, Nombre, Apellido, Telefono, Edad, Domicilio, ID_Gerente) VALUES
(2630867, 'Alfredo', 'Martinez', '34766613', 26, 'Federal 333', 5942572),
(9922377, 'Alexander', 'Martinez', '35554872', 28, 'Camino viejo 123', 5942572),
(3833745, 'Maria', 'Zapata', '35354455', 34, 'Boulevard 85', 5942572),
(2520477, 'Egidio', 'Lopez', '33444383', 24, 'Rosas 996', 5942572),
(9611338, 'Haynnes', 'Ortiz', '35400189', 27, 'General Diaz 343', 5942572),
(4245367, 'Alexandra', 'Zapata', '33467136', 31, 'Ingenieros 234', 5942572),
(5942572, 'Jesus', 'Agudelo', '34616222', 35, NULL, NULL),
(2858690, 'Elena', 'Aizpurua', '35367136', 37, 'Sierra del tigre 299', 5942572),
(2310967, 'Jose', 'Mira', '35403810', 25, 'Calle 25 interior 2', 5942572),
(6931035, 'Albero', 'Villa', '33631010', 28, 'Carniceros 233', 5942572),
(6332756, 'Reinaldo', 'Gonzalez', '36642727', 43, 'Vallarta 711', 5942572);

-- ========= Creación de la Tabla: Local =========
CREATE TABLE Local (
    ID_Local INT PRIMARY KEY,
    Letra_zona VARCHAR(5),
    Direccion VARCHAR(255),
    Telefono VARCHAR(20)
);

-- ========= Inserción de Datos: Local =========
INSERT INTO Local (ID_Local, Letra_zona, Direccion, Telefono) VALUES
(1, 'A', 'Av de las Ros', '357894'),
(2, 'B', 'Calle ponient', '377896'),
(3, 'C', 'Insurgentes 5', '347899'),
(4, 'D', 'Rinconada de', '378341'),
(5, 'E', 'Americas 299', NULL);

-- ========= Creación de la Tabla: Tamaño =========
CREATE TABLE Tamaño (
    Tamaño VARCHAR(5) PRIMARY KEY,
    Descripcion VARCHAR(50),
    Tamaño_en_CMS INT
);

-- ========= Inserción de Datos: Tamaño =========
INSERT INTO Tamaño (Tamaño, Descripcion, Tamaño_en_CMS) VALUES
('P', 'Pequeña', 20),
('M', 'Mediano', 30),
('G', 'Grande', 40),
('EG', 'Extra Grande', 50);

-- ========= Creación de la Tabla: Ingredientes =========
CREATE TABLE Ingredientes (
    Ingredientes VARCHAR(50),
    clave_ingrediente VARCHAR(10) PRIMARY KEY,
    precio_porcion INT
);

-- ========= Inserción de Datos: Ingredientes =========
INSERT INTO Ingredientes (Ingredientes, clave_ingrediente, precio_porcion) VALUES
('Pepperoni', 'pep', 8),
('Cebolla', 'ceb', 5),
('Pimiento', 'pim', 10),
('Salchicha', 'sal', 5),
('Piña', 'piñ', 8),
('queso', 'que', 5);

-- ========= Creación de la Tabla: Productos =========
CREATE TABLE Productos (
    Producto VARCHAR(50),
    clave_producto VARCHAR(10) PRIMARY KEY
);

-- ========= Inserción de Datos: Productos =========
INSERT INTO Productos (Producto, clave_producto) VALUES
('Pizza', 'pzz'),
('Calzone', 'clz'),
('Quesadilla', 'qsd'),
('Burrito', 'brr');

-- ========= Creación de la Tabla: Venta_detalle =========
CREATE TABLE Venta_detalle (
    ID_venta INT PRIMARY KEY,
    Tipo VARCHAR(20)
);

-- ========= Inserción de Datos: Venta_detalle =========
INSERT INTO Venta_detalle (ID_venta, Tipo) VALUES
(1, 'Local'), (2, 'Llevar'), (3, 'Llevar'), (4, 'Local'), (5, 'Llevar'),
(6, 'Local'), (7, 'Llevar'), (8, 'Local'), (9, 'Local'), (10, 'Llevar'),
(11, 'Llevar'), (12, 'Llevar'), (13, 'Local'), (14, 'Local'), (15, 'Llevar'),
(16, 'Llevar'), (17, 'Llevar'), (18, 'Local'), (19, 'Llevar'), (20, 'Llevar'),
(21, 'Local'), (22, 'Llevar');

-- ========= Creación de la Tabla: Ventas =========
CREATE TABLE Ventas (
    Fecha DATE,
    ID_local INT,
    clave_productventa VARCHAR(20),
    venta_empleado BIGINT
);

-- ========= Inserción de Datos: Ventas =========
INSERT INTO Ventas (Fecha, ID_local, clave_productventa, venta_empleado) VALUES
('2018-11-18', 2, 'pzz', 13022630867),
('2018-09-17', 2, 'clz', 9532310967),
('2018-10-18', 4, 'brr', 12866931035),
('2018-10-30', 1, 'brr', 8899922377),
('2018-10-16', 1, 'qsd', 4942630867),
('2018-11-13', 3, 'pzz', 5449611338),
('2018-07-18', 5, 'pzz', 14446332756),
('2018-07-05', 1, 'pzz', 4352520477),
('2018-08-20', 1, 'qsd', 12039922377),
('2018-08-22', 1, 'brr', 10386332756),
('2018-06-08', 1, 'brr', 4043833745),
('2019-09-03', 1, 'pzz', 10625728566),
('2019-10-14', 3, 'qsd', 10562310967),
('2019-09-27', 1, 'clz', 3033833745),
('2019-12-15', 1, 'brr', 8712520477),
('2019-07-30', 3, 'brr', 10625728566),
('2019-07-25', 1, 'pzz', 13766332756),
('2019-10-14', 3, 'pzz', 9572310967),
('2019-08-14', 2, 'clz', 9272310967),
('2019-10-01', 1, 'pzz', 14552310967),
('2019-06-20', 1, 'qsd', 4975728566),
('2019-07-25', 3, 'clz', 11792310967);
