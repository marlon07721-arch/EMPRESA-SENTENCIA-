-- ============================================================
-- PARTE 3. DQL - LENGUAJE DE CONSULTA DE DATOS
-- Las 19 consultas del taller, numeradas y comentadas.
-- Sentencias: SELECT
-- Requiere haber ejecutado antes Parte1_DDL.sql y Parte2_DML.sql
-- ============================================================

USE Seccion7_EmpresaDB;

-- ============================================================
-- NIVEL 3. FUNCIONES DE AGREGACION
-- ============================================================

-- 1. Calcular el salario promedio de todos los empleados.
SELECT AVG(Salario) AS SalarioPromedio
FROM Empleado;

-- 2. Obtener el salario mas alto y el salario mas bajo de la empresa.
SELECT MAX(Salario) AS SalarioMaximo,
       MIN(Salario) AS SalarioMinimo
FROM Empleado;

-- 3. Contar el numero total de empleados registrados.
SELECT COUNT(*) AS TotalEmpleados
FROM Empleado;

-- 4. Calcular la suma de todos los salarios de la empresa.
SELECT SUM(Salario) AS TotalSalarios
FROM Empleado;

-- 5. Determinar la edad promedio de los empleados.
SELECT AVG(Edad) AS EdadPromedio
FROM Empleado;

-- ============================================================
-- NIVEL 4. AGRUPAMIENTO - GROUP BY Y HAVING
-- ============================================================

-- 6. Determinar cuantos empleados tiene cada departamento.
SELECT DeptID, COUNT(*) AS CantidadEmpleados
FROM Empleado
GROUP BY DeptID;

-- 7. Calcular el salario promedio de cada departamento.
SELECT DeptID, AVG(Salario) AS SalarioPromedio
FROM Empleado
GROUP BY DeptID;

-- 8. Mostrar los departamentos cuya cantidad de empleados sea superior a 3.
SELECT DeptID, COUNT(*) AS CantidadEmpleados
FROM Empleado
GROUP BY DeptID
HAVING COUNT(*) > 3;

-- 9. Mostrar los departamentos cuyo salario promedio sea superior a $4.000.000.
SELECT DeptID, AVG(Salario) AS SalarioPromedio
FROM Empleado
GROUP BY DeptID
HAVING AVG(Salario) > 4000000;

-- 10. Identificar el salario maximo registrado en cada departamento.
SELECT DeptID, MAX(Salario) AS SalarioMaximo
FROM Empleado
GROUP BY DeptID;

-- ============================================================
-- NIVEL 5. CONSULTAS CON RELACIONES - JOIN
-- ============================================================

-- 11. Mostrar el nombre y apellido de cada empleado junto con el nombre de su departamento.
SELECT E.Nombre, E.Apellido, D.NombreDepto
FROM Empleado E
INNER JOIN Departamento D ON E.DeptID = D.DeptID;

-- 12. Consultar los empleados que pertenecen al departamento de Tecnologia.
SELECT E.EmpID, E.Nombre, E.Apellido, E.Salario, D.NombreDepto
FROM Empleado E
INNER JOIN Departamento D ON E.DeptID = D.DeptID
WHERE D.NombreDepto = 'Tecnologia';

-- 13. Mostrar el nombre de cada departamento y la cantidad de empleados asociados.
SELECT D.NombreDepto, COUNT(E.EmpID) AS CantidadEmpleados
FROM Departamento D
LEFT JOIN Empleado E ON D.DeptID = E.DeptID
GROUP BY D.DeptID, D.NombreDepto;

-- 14. Consultar los empleados que trabajan en departamentos ubicados en el edificio principal.
SELECT E.Nombre, E.Apellido, D.NombreDepto, D.Ubicacion
FROM Empleado E
INNER JOIN Departamento D ON E.DeptID = D.DeptID
WHERE D.Ubicacion LIKE '%Edificio principal%';

-- 15. Mostrar el nombre del departamento, el nombre completo del empleado y su salario,
--     ordenando por departamento y salario de mayor a menor.
SELECT D.NombreDepto,
       CONCAT(E.Nombre, ' ', E.Apellido) AS NombreCompleto,
       E.Salario
FROM Empleado E
INNER JOIN Departamento D ON E.DeptID = D.DeptID
ORDER BY D.NombreDepto ASC, E.Salario DESC;

-- ============================================================
-- NIVEL 6. SUBCONSULTAS
-- ============================================================

-- 16. Consultar los empleados que tienen un salario superior al salario promedio de la empresa.
SELECT EmpID, Nombre, Apellido, Salario
FROM Empleado
WHERE Salario > (SELECT AVG(Salario) FROM Empleado);

-- 17. Identificar los empleados que reciben el salario mas alto de toda la empresa.
SELECT EmpID, Nombre, Apellido, Salario
FROM Empleado
WHERE Salario = (SELECT MAX(Salario) FROM Empleado);

-- 18. Consultar los empleados cuyo salario sea superior al salario promedio de su departamento.
SELECT E.EmpID, E.Nombre, E.Apellido, E.DeptID, E.Salario
FROM Empleado E
WHERE E.Salario > (SELECT AVG(E2.Salario)
                   FROM Empleado E2
                   WHERE E2.DeptID = E.DeptID);

-- 19. Identificar el departamento que tiene el mayor numero de empleados.
SELECT D.NombreDepto, COUNT(*) AS CantidadEmpleados
FROM Empleado E
INNER JOIN Departamento D ON E.DeptID = D.DeptID
GROUP BY D.DeptID, D.NombreDepto
HAVING COUNT(*) = (SELECT MAX(Cantidad)
                   FROM (SELECT COUNT(*) AS Cantidad
                         FROM Empleado
                         GROUP BY DeptID) AS T);
