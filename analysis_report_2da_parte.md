# RESULTADOS DE LAS CONSULTAS - 2DA PARTE

## Consulta 0 - prueba de los datos para verificar la importación

**Tabla enrollments:**

| id | student_id | course_id | enrollment_date | completion_percentage | passed | monthly_fee_paid |
| -- | ---------- | --------- | --------------- | --------------------- | ------ | ---------------- |
| 1  | 1          | 1         | 2024-03-10      | 85                    | true   | 49.99            |
| 2  | 1          | 2         | 2024-04-15      | 60                    | false  | 39.99            |
| 3  | 2          | 1         | 2024-03-12      | 92                    | true   | 49.99            |
| 4  | 2          | 3         | 2024-05-01      | 78                    | true   | 59.99            |
| 5  | 3          | 2         | 2024-06-20      | 5                     | false  | 39.99            |


**Tabla students:**

| id | name            | email                                | signup_date |
| -- | --------------- | ------------------------------------ | ----------- |
| 1  | Emily Watson    | emily.watson@student.edutrack.com    | 2024-01-15  |
| 2  | Klaus Weber     | klaus.weber@student.edutrack.com     | 2024-01-20  |
| 3  | Lucia Fernandes | lucia.fernandes@student.edutrack.com | 2024-02-03  |
| 4  | Marco Rossi     | marco.rossi@student.edutrack.com     | 2024-02-10  |
| 5  | Yuki Nakamura   | yuki.nakamura@student.edutrack.com   | 2024-03-05  |
| 6  | Pierre Dubois   | pierre.dubois@student.edutrack.com   | 2024-03-18  |
| 7  | Priya Sharma    | priya.sharma@student.edutrack.com    | 2024-04-01  |
| 8  | Giulia Romano   | giulia.romano@student.edutrack.com   | 2024-05-07  |


**Tabla Courses:**

| id | title                  | category    | instructor_name    | monthly_fee |
| -- | ---------------------- | ----------- | ------------------ | ----------- |
| 1  | Intro to Python        | Programming | Marta López        | 49.99       |
| 2  | Web Design Basics      | Design      | Carlos Vega        | 39.99       |
| 3  | Data Analysis with SQL | Data        | Marta López        | 59.99       |
| 4  | Digital Marketing 101  | Marketing   | Lucia Prades       | 29.99       |
| 5  | Advanced Python        | Programming | Carlos Vega        | 69.99       |
| 6  | UI/UX Fundamentals     | Design      | Pending assignment | 44.99       |
| 7  | Email Campaigns        | Marketing   | Lucia Prades       | 19.99       |


## Consultas — INNER JOIN


### 1. Listar todas las inscripciones mostrando el nombre completo del estudiante, el título del curso y su porcentaje de completado
| name            | title                  | completion_percentage |
| --------------- | ---------------------- | --------------------- |
| Emily Watson    | Intro to Python        | 85                    |
| Emily Watson    | Web Design Basics      | 60                    |
| Klaus Weber     | Intro to Python        | 92                    |
| Klaus Weber     | Data Analysis with SQL | 78                    |
| Lucia Fernandes | Web Design Basics      | 5                     |
| Lucia Fernandes | Digital Marketing 101  | 3                     |
| Marco Rossi     | Advanced Python        | 95                    |
| Marco Rossi     | Intro to Python        | 88                    |
| Yuki Nakamura   | Data Analysis with SQL | 45                    |
| Yuki Nakamura   | UI/UX Fundamentals     | 0                     |
| Pierre Dubois   | UI/UX Fundamentals     | 0                     |
| Priya Sharma    | Digital Marketing 101  | 70                    |
| Priya Sharma    | Intro to Python        | 55                    |
| Pierre Dubois   | Data Analysis with SQL | 20                    |
| Emily Watson    | Advanced Python        | 40                    |
| Lucia Fernandes | Advanced Python        | 0                     |


### 2. Mostrar el nombre y email de los estudiantes que han aprobado al menos un curso, junto con el título del curso que aprobaron
| name         | email                             | title                  |
| ------------ | --------------------------------- | ---------------------- |
| Emily Watson | emily.watson@student.edutrack.com | Intro to Python        |
| Klaus Weber  | klaus.weber@student.edutrack.com  | Intro to Python        |
| Klaus Weber  | klaus.weber@student.edutrack.com  | Data Analysis with SQL |
| Marco Rossi  | marco.rossi@student.edutrack.com  | Advanced Python        |
| Marco Rossi  | marco.rossi@student.edutrack.com  | Intro to Python        |
| Priya Sharma | priya.sharma@student.edutrack.com | Digital Marketing 101  |


### 3. Calcular el porcentaje de completado medio por instructor, ordenado de mayor a menor
| instructor_name    | promedio_porc_completado |
| ------------------ | ------------------------ |
| Marta López        | 66.1428571428571429      |
| Carlos Vega        | 40.0000000000000000      |
| Lucia Prades       | 36.5000000000000000      |
| Pending assignment | 0.00000000000000000000   |



## Consultas — LEFT JOIN (detección de datos faltantes)

### 4. Encontrar todos los estudiantes que no tienen ninguna inscripción — se registraron en la plataforma pero nunca se apuntaron a un curso
| id | name          |
| -- | ------------- |
| 8  | Giulia Romano |


### 5. Encontrar todos los cursos que no tienen ninguna inscripción — existen en el catálogo pero nadie se ha apuntado
| id | title           |
| -- | --------------- |
| 7  | Email Campaigns |



## Consultas — Agregación entre tablas

### 6. Contar cuántos cursos tiene inscrito cada estudiante; mostrar solo los estudiantes inscritos en más de un curso
| id | name            | cant_inscripciones |
| -- | --------------- | ------------------ |
| 1  | Emily Watson    | 3                  |
| 2  | Klaus Weber     | 2                  |
| 3  | Lucia Fernandes | 3                  |
| 4  | Marco Rossi     | 2                  |
| 5  | Yuki Nakamura   | 2                  |
| 6  | Pierre Dubois   | 2                  |
| 7  | Priya Sharma    | 2                  |


### 7. Calcular los ingresos totales por categoría usando el precio del curso de la tabla courses (monthly_fee), no el pago histórico de enrollments
| category    | monto_cursos |
| ----------- | ------------ |
| Data        | 179.97       |
| Design      | 169.96       |
| Marketing   | 59.98        |
| Programming | 409.93       |


### 8. Mostrar cada instructor junto con el número de estudiantes inscritos actualmente en sus cursos
| instructor_name    | cant_estudiantes |
| ------------------ | ---------------- |
| Carlos Vega        | 5                |
| Lucia Prades       | 2                |
| Marta López        | 7                |
| Pending assignment | 2                |



## Consultas — Integridad de datos

### 9. Comprobar si hay inscripciones cuyo student_id no corresponde a ningún estudiante existente (registros huérfanos)
Success. No rows returned

### 10. Comprobar si hay inscripciones cuyo course_id no corresponde a ningún curso existente (registros huérfanos)
Success. No rows returned
