-- =============================================
-- FINAL LP3 / DAI5 / TP4 - Script de base de datos
-- Respeta EXACTAMENTE la estructura pedida en el examen
-- =============================================

CREATE DATABASE FinalTP4;
GO
USE FinalTP4;
GO

CREATE TABLE Medidores (
    id INT PRIMARY KEY IDENTITY(1,1),
    domicilio VARCHAR(100) NOT NULL,
    tarifaKwh DECIMAL(10,2)
);

CREATE TABLE Lecturas (
    id INT PRIMARY KEY IDENTITY(1,1),
    idMedidor INT NOT NULL,
    kwh DECIMAL(10,2),
    fecha DATE,
    FOREIGN KEY (idMedidor) REFERENCES Medidores(id)
);
GO

-- Punto 1 (alumnos regulares): precarga de al menos 2 medidores
INSERT INTO Medidores (domicilio, tarifaKwh) VALUES ('Alem 100', 85.50);
INSERT INTO Medidores (domicilio, tarifaKwh) VALUES ('San Martin 250', 92.00);
INSERT INTO Medidores (domicilio, tarifaKwh) VALUES ('Belgrano 1234', 78.25);
GO
