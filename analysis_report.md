# RESULTADOS DE LAS CONSULTAS

## Consulta 0 - probar la importación

| id | student_id | student_name    | student_email                        | course_id | course_title           | category    | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor  |
| -- | ---------- | --------------- | ------------------------------------ | --------- | ---------------------- | ----------- | --------------- | --------------------- | ------ | ---------------- | ----------- |
| 1  | 1          | Emily Watson    | emily.watson@student.edutrack.com    | 1         | Intro to Python        | Programming | 2024-03-10      | 85                    | true   | 49.99            | Marta López |
| 2  | 1          | Emily Watson    | emily.watson@student.edutrack.com    | 2         | Web Design Basics      | Design      | 2024-04-15      | 60                    | false  | 39.99            | Carlos Vega |
| 3  | 2          | Klaus Weber     | klaus.weber@student.edutrack.com     | 1         | Intro to Python        | Programming | 2024-03-12      | 92                    | true   | 49.99            | Marta López |
| 4  | 2          | Klaus Weber     | klaus.weber@student.edutrack.com     | 3         | Data Analysis with SQL | Data        | 2024-05-01      | 78                    | true   | 59.99            | Marta López |
| 5  | 3          | Lucia Fernandes | lucia.fernandes@student.edutrack.com | 2         | Web Design Basics      | Design      | 2024-06-20      | 5                     | false  | 39.99            | Carlos Vega |


## Consultas — Lectura y filtrado


### Listar todas las inscripciones del curso 'Intro to Python', mostrando nombre del estudiante, email y porcentaje de completado


### Obtener todas las inscripciones donde completion_percentage sea menor que 10 — estos son posibles abandonos


### Encontrar todas las inscripciones donde el campo instructor sea NULL


### Listar los 5 estudiantes con mayor completion_percentage que todavía no han aprobado (passed = false)


### Mostrar todas las inscripciones creadas en el último año, ordenadas por enrollment_date descendente


## Consultas — Corrección de datos


### INSERT del registro de inscripción faltante indicado en el brief (el nombre del estudiante, email, curso, fecha y valores iniciales están especificados en los comentarios del archivo edutrack.sql)

### UPDATE de todas las inscripciones donde instructor sea NULL — asignar el valor por defecto 'Pending assignment'

### DELETE de todas las inscripciones ligadas a las cuentas de prueba importadas (@test.com) — confirmar las filas afectadas con un SELECT previo


## Consultas — Agregación e informe


### Contar el número de inscripciones agrupado por category

### Calcular el promedio de completion_percentage agrupado por course_title, ordenado de menor a mayor

### Mostrar únicamente los cursos con más de 3 inscripciones (usar HAVING)

### Calcular los ingresos totales (SUM de monthly_fee_paid) agrupados por category, ordenados de mayor a menor

