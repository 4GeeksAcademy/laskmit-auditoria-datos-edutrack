-- ============================================================
-- RELACION DE CONSULTAS EFECTUADAS
-- ============================================================

-- Consulta 0 para probar la importacion en supabase
-- ------------------------------------------------------------
SELECT * FROM enrollments LIMIT 5;
SELECT * FROM students;
SELECT * FROM courses;

-- ------------------------------------------------------------
-- Consultas — Lectura y filtrado
-- ------------------------------------------------------------
-- 1. Listar todas las inscripciones del curso 'Intro to Python', mostrando nombre del estudiante, email y porcentaje de completado
SELECT student_name, student_email, completion_percentage FROM enrollments
WHERE course_title LIKE 'Intro to Python';

SELECT * FROM enrollments 
WHERE completion_percentage < 10;

-- 3. Encontrar todas las inscripciones donde el campo instructor sea NULL
SELECT * FROM enrollments 
WHERE instructor IS NULL;

-- 4. Listar los 5 estudiantes con mayor completion_percentage que todavía no han aprobado (passed = false)
SELECT * FROM enrollments 
WHERE PASSED IS false
order by completion_percentage desc
LIMIT 5;

-- 5. Mostrar todas las inscripciones creadas en el último año, ordenadas por enrollment_date descendente
-- Query para el último año (o sea: desde agosto 2025)
SELECT * FROM enrollments 
WHERE enrollment_date >= (CURRENT_DATE - INTERVAL '1 year')
ORDER BY enrollment_date DESC;
-- Query para el año 2025:
SELECT * FROM enrollments 
WHERE enrollment_date >= '2025-01-01' 
  AND enrollment_date <= '2025-12-31'
ORDER BY enrollment_date DESC;

-- ------------------------------------------------------------
-- Consultas — Corrección de datos
-- ------------------------------------------------------------

-- 6. INSERT del registro de inscripción faltante indicado en el brief (el nombre del estudiante, email, curso, fecha y valores iniciales están especificados en los comentarios del archivo edutrack.sql)
INSERT INTO enrollments (id, student_id, student_name, student_email, course_id, course_title, category, enrollment_date, completion_percentage, passed, monthly_fee_paid, instructor) VALUES
(18,  3, 'Lucia Fernandes', 'lucia.fernandes@student.edutrack.com',    5, 'Advanced Python', 'Programming', '2025-04-01', 0, FALSE,  69.99, 'Carlos Vega');
-- Select para mostrar que se insertó:
SELECT student_id, student_name, enrollment_date FROM enrollments
WHERE id = 18;

-- 7. UPDATE de todas las inscripciones donde instructor sea NULL — asignar el valor por defecto 'Pending assignment'
UPDATE enrollments
SET instructor = 'Pending assignment' 
WHERE instructor IS NULL;
-- listar los modificados para revisar que se hizo
SELECT student_id, student_name, enrollment_date, instructor FROM enrollments
WHERE instructor LIKE 'Pending assignment' ;

-- 8. DELETE de todas las inscripciones ligadas a las cuentas de prueba importadas (@test.com) — confirmar las filas afectadas con un SELECT previo
-- Verificación previa de los seleccionados
SELECT student_id, student_name, student_email FROM enrollments
WHERE student_email LIKE '%test.com';
-- Instrucción para eliminarlos:
DELETE FROM enrollments
WHERE student_email LIKE '%test.com';
-- verificar que se eliminaron
SELECT student_id, student_name, student_email FROM enrollments
WHERE student_email LIKE '%test.com';

-- ------------------------------------------------------------
-- Consultas — Agregación e informe
-- ------------------------------------------------------------

-- 9. Contar el número de inscripciones agrupado por category
SELECT category, COUNT(*) AS Cant_Inscripciones
FROM enrollments
GROUP BY category;

-- 10. Calcular el promedio de completion_percentage agrupado por course_title, ordenado de menor a mayor
SELECT course_title, AVG(completion_percentage) AS Promedio_porc_completado
FROM enrollments
GROUP BY course_title
ORDER BY Promedio_porc_completado;

-- 11. Mostrar únicamente los cursos con más de 3 inscripciones (usar HAVING)
SELECT course_title, COUNT(*) AS Cant_inscripciones
FROM enrollments
GROUP BY course_title
HAVING COUNT(*) > 3;

-- 12. Calcular los ingresos totales (SUM de monthly_fee_paid) agrupados por category, ordenados de mayor a menor
SELECT category, SUM(monthly_fee_paid) AS Ingresos_totales
FROM enrollments
GROUP BY category
ORDER BY Ingresos_totales DESC;

