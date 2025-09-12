-- SQL Script to Create and Populate the Database
-- Generated based on the provided image.

-- To ensure the script can be re-run, we can drop existing tables first.
-- Uncomment the following lines if you need to reset the tables.
/*
DROP TABLE IF EXISTS Vendedores;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Zonas;
DROP TABLE IF EXISTS Productos;
DROP TABLE IF EXISTS Dias;
*/

-- =============================================
-- Table: Zonas
-- =============================================
CREATE TABLE Zonas (
    ID_Zona INT PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL
);

INSERT INTO Zonas (ID_Zona, Nombre) VALUES
(1, 'Norte'),
(2, 'Centro'),
(3, 'Este'),
(4, 'Sur');


-- =============================================
-- Table: Productos
-- =============================================
CREATE TABLE Productos (
    ID_Producto INT PRIMARY KEY,
    Producto VARCHAR(100) NOT NULL
);

INSERT INTO Productos (ID_Producto, Producto) VALUES
(1, 'Verano'),
(2, 'Oficina'),
(3, 'Playa'),
(4, 'Hogar'),
(5, 'Ninos'),
(6, 'Consultorio'),
(7, 'Remates');


-- =============================================
-- Table: Dias
-- =============================================
CREATE TABLE Dias (
    ID_Dia INT PRIMARY KEY,
    Dia_semana VARCHAR(20) NOT NULL
);

INSERT INTO Dias (ID_Dia, Dia_semana) VALUES
(1, 'Domingo'),
(2, 'Lunes'),
(3, 'Martes'),
(4, 'Miercoles'),
(5, 'Jueves'),
(6, 'Viernes'),
(7, 'Sabado');


-- =============================================
-- Table: Clientes
-- =============================================
CREATE TABLE Clientes (
    ID_Cliente INT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Direccion VARCHAR(255),
    Av_Referen VARCHAR(255),
    Pais VARCHAR(50),
    Telefono VARCHAR(20),
    Clasificacion_credito VARCHAR(20)
);

INSERT INTO Clientes (ID_Cliente, Nombre, Direccion, Av_Referen, Pais, Telefono, Clasificacion_credito) VALUES
(1, 'Juan B & C', 'Nombre 232', 'Calle 56', 'Colombia', '36-555555', 'AA'),
(2, 'Sierra del Excelente', 'Av. del Rio 878', 'Av. del Rio', 'Mexico', '51-86-6666', 'A'),
(3, 'La buena Tabla MW', 'Flores del sol 878', 'Calle 56', 'Mexico', '52-51-7777', 'B'),
(4, 'Aguas y Tubs MM', 'Rio sur 875', 'Av. del Rio', 'Brazil', '56-52-1117', 'BB'),
(5, 'Superland', 'Avenida del Libertador 874', 'Calle 56', 'Honduras', '', 'B'),
(6, 'Pacifico Norte & Co', 'Constitucion 2222', 'Constitucion', 'Salvador', '513-663333', 'B'),
(7, 'The LandLord', 'Calle Arencon 85', 'Calle Arencon', 'Uruguay', '586-63222', 'CC'),
(8, 'Ton & A', 'Herman Milltano 2390', 'Calle', 'Costa Rica', '336-632993', 'C'),
(9, 'JKP Asesores', 'Flores 323', 'Av. del Rio', 'Argentina', '54-713300', 'C'),
(10, 'Bienestar Land', 'Independencia 548', 'Independencia', 'Paraguay', '595-104763', 'C');


-- =============================================
-- Table: Vendedores
-- Note: A self-referencing foreign key for supervision will be added after data insertion.
-- =============================================
CREATE TABLE Vendedores (
    ID_Vendedor INT PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Apellido VARCHAR(50) NOT NULL,
    Telefono VARCHAR(20),
    Estado_Civil VARCHAR(20),
    Edad INT,
    Salario INT,
    ID_supervision INT NULL
);

INSERT INTO Vendedores (ID_Vendedor, Nombre, Apellido, Telefono, Estado_Civil, Edad, Salario, ID_supervision) VALUES
(1, 'ANTONIO', 'SANCHEZ', '52-3535653', 'Soltero', 25, 40823, 21),
(2, 'ADELA', 'MANERO', '52-8493820', 'Casado', 34, 28245, 21),
(3, 'AMPARO', 'CARRASCO', '52-8389387', 'Casado', 45, 43789, 9),
(4, 'FRANCISCO', 'CUEVAS', '52-8393090', 'Casado', 55, 30280, 21),
(5, 'DAVID', 'CUEVAS', '52-3593037', 'Casado', 43, 17574, 21),
(6, 'JUAN', 'FERRERO', '52-837805', 'Soltero', 38, 36839, 21),
(7, 'JOSE ANTONIO', 'MADERO', '52-834888', 'Soltero', 29, 17838, 21),
(8, 'LEON', 'LEON', '52-874444', 'Soltero', 38, 36138, 21),
(9, 'DANIEL', 'HERNANDEZ', '52-958477', 'Casado', 57, 33382, NULL),
(10, 'JOSE LUIS', 'MARTINEZ', '52-848628', 'Soltero', 44, 28831, 9),
(11, 'FRANCISCO JAVIER', 'GARCIA', '52-8483848', 'Casado', 47, 54825, 9),
(12, 'ELENA', 'FERNANDEZ', '52-782484', 'Soltero', 28, 17828, 9),
(13, 'RAUL', 'PEREZ', '52-88476', 'Soltero', 33, 33852, 9),
(14, 'ALEJANDRO', 'JIMENEZ', '52-354585', 'Soltero', 28, 42873, 9),
(15, 'MIGUEL', 'RUIZ', '52-488206', 'Casado', 28, 33489, 9),
(16, 'MARIA DOLORES', 'SAENZ', '52-874880', 'Casado', 55, 29563, 9),
(17, 'LAURA', 'GONZALEZ', '52-783832', 'Soltero', 25, 26488, 9),
(18, 'MARIA TERESA', 'LOPEZ', '52-987896', 'Casado', 34, 43809, 9),
(19, 'IVAN', 'GOMEZ', '52-837483', 'Casado', 45, 41309, 9),
(20, 'CRISTINA', 'RODRIGUEZ', '52-988484', 'Soltero', 55, 24800, 9),
(21, 'MARTA', 'MORENO', '52-8374889', 'Soltero', 43, 33800, 32),
(22, 'MARIA ANGELES', 'ALONSO', '52-9830934', 'Soltero', 38, 31385, 9),
(23, 'FRANCISCA', 'PASCUAL', '52-9595037', 'Casado', 29, 26306, 9),
(24, 'JULIA', 'GUTIERREZ', '52-787472', 'Soltero', 38, 40709, 9),
(25, 'MARIA ISABEL', 'GIL', '52-734501', 'Soltero', 37, 44213, 9),
(26, 'MARIA JOSE', 'DIAZ', '52-870847', 'Soltero', 33, 30220, 9),
(27, 'ANTONIA', 'MARIN', '52-748806', 'Soltero', 43, 32272, 9),
(28, 'DOLORES', 'IZQUIERDO', '52-732301', 'Casado', 57, 18052, 21),
(29, 'ALVARO', 'PEREZ', '52-8488390', 'Casado', 44, 22234, 21),
(30, 'PABLO', 'SANCHEZ', '52-848744', 'Casado', 47, 35210, 21),
(31, 'JUAN JOSE', 'CALVO', '52-545233', 'Soltero', 28, 17828, 21),
(32, 'DIEGO', 'SAEZ', '52-55542', 'Casado', 50, 16786, NULL),
(33, 'MARIA VICTORIA', 'IBAÑEZ', '52-830806', 'Soltero', 38, 27834, 21),
(34, 'EVA MARIA', 'BLANCO', '52-83603', 'Soltero', 56, 35691, 21),
(35, 'INES', 'GARRIDO', '52-5326004', 'Casado', 34, 34836, 21),
(36, 'MIRIAM', 'GUTIERREZ', '52-632094', 'Soltero', 27, 38620, 21),
(37, 'MARIA ROSA', 'ALVAREZ', '52-8881371', 'Soltero', 28, 42870, 21),
(38, 'MIGUEL', 'GALLARDO', '52-832001', 'Casado', 45, 41784, 21),
(39, 'LORENA', 'MUÑOZ', '52-848031', 'Casado', 30, 31278, 21),
(40, 'ANA BELEN', 'SANTAMARIA', '52-832445', 'Casado', 30, 38063, 21),
(41, 'MARIA ELENA', 'BENITO', '52-712422', 'Casado', 55, 38036, 21),
(42, 'JUAN MANUEL', 'RAMIREZ', '52-834004', 'Soltero', 29, 44484, 21),
(43, 'JOAQUIN', 'OCHOA', '52-7824845', 'Casado', 40, 44089, 21),
(44, 'SANTIAGO', 'DIAZ', '52-848248', 'Casado', 55, 30129, 21),
(45, 'VICTOR', 'ORTEGA', '52-8438111', 'Soltero', 59, 27805, 21),
(46, 'EDUARDO', 'HERCE', '52-85847114', 'Soltero', 53, 18813, 21),
(47, 'JESUS', 'VIDAL', '52-783711', 'Casado', 51, 21820, 21),
(48, 'ALBERTO', 'MARTIN', '52-848845', 'Casado', 31, 21881, 21),
(49, 'JAIME', 'GABARRI', '52-8454005', 'Soltero', 31, 18054, 21);


-- =============================================
-- Add Foreign Key Constraint for Supervision
-- This constraint makes the ID_supervision column in Vendedores
-- refer to another Vendedor's ID, creating a hierarchy.
-- =============================================
ALTER TABLE Vendedores
ADD CONSTRAINT FK_Supervisor
FOREIGN KEY (ID_supervision) REFERENCES Vendedores(ID_Vendedor);

-- End of script.
