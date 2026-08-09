# RESULTADOS DE LAS CONSULTAS

## Consulta 0 - probar la importación

**Tabla enrollments (primeros 5):**

| id | student_id | student_name    | student_email                        | course_id | course_title           | category    | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor  |
| -- | ---------- | --------------- | ------------------------------------ | --------- | ---------------------- | ----------- | --------------- | --------------------- | ------ | ---------------- | ----------- |
| 1  | 1          | Emily Watson    | emily.watson@student.edutrack.com    | 1         | Intro to Python        | Programming | 2024-03-10      | 85                    | true   | 49.99            | Marta López |
| 2  | 1          | Emily Watson    | emily.watson@student.edutrack.com    | 2         | Web Design Basics      | Design      | 2024-04-15      | 60                    | false  | 39.99            | Carlos Vega |
| 3  | 2          | Klaus Weber     | klaus.weber@student.edutrack.com     | 1         | Intro to Python        | Programming | 2024-03-12      | 92                    | true   | 49.99            | Marta López |
| 4  | 2          | Klaus Weber     | klaus.weber@student.edutrack.com     | 3         | Data Analysis with SQL | Data        | 2024-05-01      | 78                    | true   | 59.99            | Marta López |
| 5  | 3          | Lucia Fernandes | lucia.fernandes@student.edutrack.com | 2         | Web Design Basics      | Design      | 2024-06-20      | 5                     | false  | 39.99            | Carlos Vega |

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
| 8  | James Miller    | james.miller@test.com                | 2024-04-12  |
| 9  | Alex Chen       | alex.chen@test.com                   | 2024-04-12  |
| 10 | Hans Schneider  | hans.schneider@student.edutrack.com  | 2024-05-07  |

**Tabla Courses:**

| id | title                  | category    | instructor_name | monthly_fee |
| -- | ---------------------- | ----------- | --------------- | ----------- |
| 1  | Intro to Python        | Programming | Marta López     | 49.99       |
| 2  | Web Design Basics      | Design      | Carlos Vega     | 39.99       |
| 3  | Data Analysis with SQL | Data        | Marta López     | 59.99       |
| 4  | Digital Marketing 101  | Marketing   | Lucia Prades    | 29.99       |
| 5  | Advanced Python        | Programming | Carlos Vega     | 69.99       |
| 6  | UI/UX Fundamentals     | Design      | null            | 44.99       |
| 7  | Email Campaigns        | Marketing   | Lucia Prades    | 19.99       |

## Consultas — Lectura y filtrado


### 1. Listar todas las inscripciones del curso 'Intro to Python', mostrando nombre del estudiante, email y porcentaje de completado
| student_name | student_email                     | completion_percentage |
| ------------ | --------------------------------- | --------------------- |
| Emily Watson | emily.watson@student.edutrack.com | 85                    |
| Klaus Weber  | klaus.weber@student.edutrack.com  | 92                    |
| Marco Rossi  | marco.rossi@student.edutrack.com  | 88                    |
| James Miller | james.miller@test.com             | 30                    |
| Priya Sharma | priya.sharma@student.edutrack.com | 55                    |


### 2. Obtener todas las inscripciones donde completion_percentage sea menor que 10 — estos son posibles abandonos
| id | student_id | student_name    | student_email                        | course_id | course_title          | category  | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor   |
| -- | ---------- | --------------- | ------------------------------------ | --------- | --------------------- | --------- | --------------- | --------------------- | ------ | ---------------- | ------------ |
| 5  | 3          | Lucia Fernandes | lucia.fernandes@student.edutrack.com | 2         | Web Design Basics     | Design    | 2024-06-20      | 5                     | false  | 39.99            | Carlos Vega  |
| 6  | 3          | Lucia Fernandes | lucia.fernandes@student.edutrack.com | 4         | Digital Marketing 101 | Marketing | 2024-07-01      | 3                     | false  | 29.99            | Lucia Prades |
| 10 | 5          | Yuki Nakamura   | yuki.nakamura@student.edutrack.com   | 6         | UI/UX Fundamentals    | Design    | 2024-10-11      | 0                     | false  | 44.99            | null         |
| 11 | 6          | Pierre Dubois   | pierre.dubois@student.edutrack.com   | 6         | UI/UX Fundamentals    | Design    | 2024-11-05      | 0                     | false  | 44.99            | null         |

### 3. Encontrar todas las inscripciones donde el campo instructor sea NULL
| id | student_id | student_name  | student_email                      | course_id | course_title       | category | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor |
| -- | ---------- | ------------- | ---------------------------------- | --------- | ------------------ | -------- | --------------- | --------------------- | ------ | ---------------- | ---------- |
| 10 | 5          | Yuki Nakamura | yuki.nakamura@student.edutrack.com | 6         | UI/UX Fundamentals | Design   | 2024-10-11      | 0                     | false  | 44.99            | null       |
| 11 | 6          | Pierre Dubois | pierre.dubois@student.edutrack.com | 6         | UI/UX Fundamentals | Design   | 2024-11-05      | 0                     | false  | 44.99            | null       |

### 4. Listar los 5 estudiantes con mayor completion_percentage que todavía no han aprobado (passed = false)
| id | student_id | student_name  | student_email                      | course_id | course_title           | category    | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor  |
| -- | ---------- | ------------- | ---------------------------------- | --------- | ---------------------- | ----------- | --------------- | --------------------- | ------ | ---------------- | ----------- |
| 2  | 1          | Emily Watson  | emily.watson@student.edutrack.com  | 2         | Web Design Basics      | Design      | 2024-04-15      | 60                    | false  | 39.99            | Carlos Vega |
| 15 | 7          | Priya Sharma  | priya.sharma@student.edutrack.com  | 1         | Intro to Python        | Programming | 2025-01-10      | 55                    | false  | 49.99            | Marta López |
| 9  | 5          | Yuki Nakamura | yuki.nakamura@student.edutrack.com | 3         | Data Analysis with SQL | Data        | 2024-09-03      | 45                    | false  | 59.99            | Marta López |
| 17 | 1          | Emily Watson  | emily.watson@student.edutrack.com  | 5         | Advanced Python        | Programming | 2025-03-05      | 40                    | false  | 69.99            | Carlos Vega |
| 13 | 8          | James Miller  | james.miller@test.com              | 1         | Intro to Python        | Programming | 2024-05-22      | 30                    | false  | 49.99            | Marta López |

### 5. Mostrar todas las inscripciones creadas en el último año, ordenadas por enrollment_date descendente
**Resultado con el último año:**
Success. No rows returned
Nota: realmente no hay ninguna inscripción desde agosto 2025 a la fecha.

**Resultado con fechas especificas para referirme al año 2025:**
| id | student_id | student_name  | student_email                      | course_id | course_title           | category    | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor  |
| -- | ---------- | ------------- | ---------------------------------- | --------- | ---------------------- | ----------- | --------------- | --------------------- | ------ | ---------------- | ----------- |
| 17 | 1          | Emily Watson  | emily.watson@student.edutrack.com  | 5         | Advanced Python        | Programming | 2025-03-05      | 40                    | false  | 69.99            | Carlos Vega |
| 16 | 6          | Pierre Dubois | pierre.dubois@student.edutrack.com | 3         | Data Analysis with SQL | Data        | 2025-02-20      | 20                    | false  | 59.99            | Marta López |
| 15 | 7          | Priya Sharma  | priya.sharma@student.edutrack.com  | 1         | Intro to Python        | Programming | 2025-01-10      | 55                    | false  | 49.99            | Marta López |


## Consultas — Corrección de datos


### 6. INSERT del registro de inscripción faltante indicado en el brief (el nombre del estudiante, email, curso, fecha y valores iniciales están especificados en los comentarios del archivo edutrack.sql)
**Resultado del INSERT:**
Success. No rows returned
**Resultado del Select:**
| student_id | student_name    | enrollment_date |
| ---------- | --------------- | --------------- |
| 3          | Lucia Fernandes | 2025-04-01      |


### 7. UPDATE de todas las inscripciones donde instructor sea NULL — asignar el valor por defecto 'Pending assignment'
**Resultado del Select luego de la modificación:**
| student_id | student_name  | enrollment_date | instructor         |
| ---------- | ------------- | --------------- | ------------------ |
| 5          | Yuki Nakamura | 2024-10-11      | Pending assignment |
| 6          | Pierre Dubois | 2024-11-05      | Pending assignment |
### 8. DELETE de todas las inscripciones ligadas a las cuentas de prueba importadas (@test.com) — confirmar las filas afectadas con un SELECT previo
**Verificación previa seleccionados:**
| student_id | student_name | student_email         |
| ---------- | ------------ | --------------------- |
| 8          | James Miller | james.miller@test.com |
| 9          | Alex Chen    | alex.chen@test.com    |
**Verificación posterior**
No sale ninguna fila en el resultado.


## Consultas — Agregación e informe


### 9. Contar el número de inscripciones agrupado por category
| category    | cant_inscripciones |
| ----------- | ------------------ |
| Marketing   | 2                  |
| Programming | 7                  |
| Design      | 4                  |
| Data        | 3                  |

### 10. Calcular el promedio de completion_percentage agrupado por course_title, ordenado de menor a mayor
NOTA:  Nótese que esto se está ejecutando luego de las dos eliminaciones de los test.com

| course_title           | promedio_porc_completado |
| ---------------------- | ------------------------ |
| UI/UX Fundamentals     | 0.00000000000000000000   |
| Web Design Basics      | 32.5000000000000000      |
| Digital Marketing 101  | 36.5000000000000000      |
| Advanced Python        | 45.0000000000000000      |
| Data Analysis with SQL | 47.6666666666666667      |
| Intro to Python        | 80.0000000000000000      |

### 11. Mostrar únicamente los cursos con más de 3 inscripciones (usar HAVING)
| course_title    | cant_inscripciones |
| --------------- | ------------------ |
| Intro to Python | 4                  |


### 12. Calcular los ingresos totales (SUM de monthly_fee_paid) agrupados por category, ordenados de mayor a menor
| category    | ingresos_totales |
| ----------- | ---------------- |
| Programming | 409.93           |
| Data        | 179.97           |
| Design      | 169.96           |
| Marketing   | 59.98            |
