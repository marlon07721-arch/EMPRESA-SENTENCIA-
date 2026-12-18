-- ============================================================
-- PARTE 1. DDL - LENGUAJE DE DEFINICION DE DATOS
-- Crea la base de datos y la estructura de las tablas.
-- Sentencias: CREATE, DROP
-- OJO: al ejecutarlo se borran y se vuelven a crear las tablas.
-- Orden de ejecucion: 1) DDL   2) DML   3) DQL
-- ============================================================

-- 1. CREAR Y SELECCIONAR LA BASE DE DATOS
CREATE DATABASE IF NOT EXISTS Seccion7_EmpresaDB;

USE Seccion7_EmpresaDB;

-- 2. ELIMINAR TABLAS SI YA EXISTEN (permite ejecutar el script de nuevo)
DROP TABLE IF EXISTS Empleado;
DROP TABLE IF EXISTS Departamento;

-- 3. CREAR TABLA DEPARTAMENTO
CREATE TABLE Departamento (
    DeptID       INT          NOT NULL,
    NombreDepto  VARCHAR(80)  NOT NULL,
    Ubicacion    VARCHAR(100) NOT NULL,
    CONSTRAINT PK_Departamento PRIMARY KEY (DeptID),
    CONSTRAINT UQ_Departamento_Nombre UNIQUE (NombreDepto)
);

-- 4. CREAR TABLA EMPLEADO
CREATE TABLE Empleado (
    EmpID    INT           NOT NULL,
    Nombre   VARCHAR(60)   NOT NULL,
    Apellido VARCHAR(60)   NOT NULL,
    Edad     TINYINT UNSIGNED NOT NULL,
    Salario  DECIMAL(12,2) NOT NULL,
    DeptID   INT           NOT NULL,
    CONSTRAINT PK_Empleado PRIMARY KEY (EmpID),
    CONSTRAINT FK_Empleado_Departamento
        FOREIGN KEY (DeptID)
        REFERENCES Departamento (DeptID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT CK_Empleado_Edad CHECK (Edad BETWEEN 18 AND 100),
    CONSTRAINT CK_Empleado_Salario CHECK (Salario >= 0),
    INDEX IX_Empleado_DeptID (DeptID)
);
