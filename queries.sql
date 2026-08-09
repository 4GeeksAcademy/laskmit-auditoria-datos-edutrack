-- ============================================================
-- RELACION DE CONSULTAS EFECTUADAS
-- ============================================================

-- Consulta 0 para probar la importacion en supabase
-- ------------------------------------------------------------
SELECT * FROM enrollments LIMIT 5;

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

-- INSERT del registro de inscripción faltante indicado en el brief (el nombre del estudiante, email, curso, fecha y valores iniciales están especificados en los comentarios del archivo edutrack.sql)

-- UPDATE de todas las inscripciones donde instructor sea NULL — asignar el valor por defecto 'Pending assignment'

-- DELETE de todas las inscripciones ligadas a las cuentas de prueba importadas (@test.com) — confirmar las filas afectadas con un SELECT previo


-- ------------------------------------------------------------
-- Consultas — Agregación e informe
-- ------------------------------------------------------------

-- Contar el número de inscripciones agrupado por category

-- Calcular el promedio de completion_percentage agrupado por course_title, ordenado de menor a mayor

-- Mostrar únicamente los cursos con más de 3 inscripciones (usar HAVING)

-- Calcular los ingresos totales (SUM de monthly_fee_paid) agrupados por category, ordenados de mayor a menor

