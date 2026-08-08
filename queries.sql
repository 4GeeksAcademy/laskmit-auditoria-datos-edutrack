-- ============================================================
-- RELACION DE CONSULTAS EFECTUADAS
-- ============================================================

-- Consulta 0 para probar la importacion en supabase
-- ------------------------------------------------------------
SELECT * FROM enrollments LIMIT 5;

-- ------------------------------------------------------------
-- Consultas — Lectura y filtrado
-- ------------------------------------------------------------
-- Listar todas las inscripciones del curso 'Intro to Python', mostrando nombre del estudiante, email y porcentaje de completado


-- Obtener todas las inscripciones donde completion_percentage sea menor que 10 — estos son posibles abandonos


-- Encontrar todas las inscripciones donde el campo instructor sea NULL


-- Listar los 5 estudiantes con mayor completion_percentage que todavía no han aprobado (passed = false)


-- Mostrar todas las inscripciones creadas en el último año, ordenadas por enrollment_date descendente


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

