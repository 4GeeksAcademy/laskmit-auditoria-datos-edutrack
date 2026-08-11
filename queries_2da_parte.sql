-- ============================================================
-- RELACION DE CONSULTAS EFECTUADAS - 2DA PARTE
-- ============================================================

-- Consulta 0 para probar la que los datos siguen allí.
-- ------------------------------------------------------------
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments LIMIT 5;

-- ------------------------------------------------------------
-- Consultas — INNER JOIN
-- ------------------------------------------------------------
-- 1. Listar todas las inscripciones mostrando el nombre completo del estudiante, el título del curso y su porcentaje de completado
SELECT students.name, courses.title, enrollments.completion_percentage
FROM students
INNER JOIN Enrollments 
    ON students.id = enrollments.student_id
INNER JOIN courses
    ON enrollments.course_id = courses.id
;

-- 2. Mostrar el nombre y email de los estudiantes que han aprobado al menos un curso, junto con el título del curso que aprobaron
SELECT students.name, students.email, courses.title
FROM Students
INNER JOIN enrollments 
    ON Students.id = enrollments.student_id
INNER JOIN courses
    ON enrollments.course_id = courses.id
WHERE enrollments.passed is true
;

-- 3. Calcular el porcentaje de completado medio por instructor, ordenado de mayor a menor
SELECT courses.instructor_name, AVG(enrollments.completion_percentage) AS Promedio_porc_completado
FROM enrollments
INNER JOIN courses
    ON enrollments.course_id = courses.id
GROUP BY courses.instructor_name
ORDER BY Promedio_porc_completado Desc;


-- ------------------------------------------------------------
-- Consultas — LEFT JOIN (detección de datos faltantes)
-- ------------------------------------------------------------
-- 4. Encontrar todos los estudiantes que no tienen ninguna inscripción — se registraron en la plataforma pero nunca se apuntaron a un curso
SELECT students.id, students.name
FROM students
LEFT JOIN enrollments
    ON enrollments.student_id = students.id
WHERE enrollments.student_id IS NULL;

-- 5. Encontrar todos los cursos que no tienen ninguna inscripción — existen en el catálogo pero nadie se ha apuntado
SELECT courses.id, courses.title
FROM courses
LEFT JOIN enrollments
    ON enrollments.course_id = courses.id
WHERE enrollments.course_id IS NULL;


-- ------------------------------------------------------------
-- Consultas — Agregación entre tablas
-- ------------------------------------------------------------
-- 6. Contar cuántos cursos tiene inscrito cada estudiante; mostrar solo los estudiantes inscritos en más de un curso
SELECT students.id, students.name, COUNT(*) AS Cant_inscripciones
FROM Students
INNER JOIN enrollments 
    ON Students.id = enrollments.student_id
GROUP BY students.id, students.name
HAVING COUNT(*) > 1
ORDER BY students.id ASC;

-- 7. Calcular los ingresos totales por categoría usando el precio del curso de la tabla courses (monthly_fee), no el pago histórico de enrollments
SELECT courses.category, SUM(courses.monthly_fee) AS Monto_cursos
FROM courses
INNER JOIN enrollments 
    ON courses.id = enrollments.course_id
GROUP BY courses.category
ORDER BY courses.category ASC;

-- 8. Mostrar cada instructor junto con el número de estudiantes inscritos actualmente en sus cursos
SELECT courses.instructor_name, COUNT(*) AS Cant_estudiantes
FROM courses
INNER JOIN Enrollments 
    ON courses.id = enrollments.course_id
INNER JOIN students
    ON enrollments.student_id = students.id
GROUP BY courses.instructor_name
ORDER BY courses.instructor_name ASC;

-- ------------------------------------------------------------
-- Consultas — Integridad de datos
-- ------------------------------------------------------------
-- 9. Comprobar si hay inscripciones cuyo student_id no corresponde a ningún estudiante existente (registros huérfanos)
SELECT enrollments.id
FROM enrollments
LEFT JOIN students
    ON enrollments.student_id = students.id
WHERE students.id IS NULL;

-- 10. Comprobar si hay inscripciones cuyo course_id no corresponde a ningún curso existente (registros huérfanos)
SELECT enrollments.id
FROM enrollments
LEFT JOIN courses
    ON enrollments.course_id = courses.id
WHERE courses.id IS NULL;

