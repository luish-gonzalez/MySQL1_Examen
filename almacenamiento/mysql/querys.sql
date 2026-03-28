-- =========================================================
-- MediSistema - querys.sql
-- Resolución técnica de las 15 consultas del examen
-- Compatible con MySQL 8+
-- =========================================================

USE medisistema_examen;

-- 1. Número de pacientes atendidos por cada médico.
SELECT
    m.id_medico,
    e.nombre,
    e.apellido,
    COUNT(DISTINCT c.id_paciente) AS pacientes_atendidos
FROM medico m
JOIN empleado e ON e.id_empleado = m.id_empleado
LEFT JOIN consulta c
    ON c.id_medico = m.id_medico
   AND c.estado = 'Completada'
GROUP BY m.id_medico, e.nombre, e.apellido
ORDER BY pacientes_atendidos DESC, e.apellido, e.nombre;

-- 2. Total de días de vacaciones planificadas y disfrutadas por cada empleado.
SELECT
    e.id_empleado,
    e.nombre,
    e.apellido,
    SUM(CASE
        WHEN v.tipo_vacacion = 'Planificada' THEN DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1
        ELSE 0
    END) AS dias_planificados,
    SUM(CASE
        WHEN v.tipo_vacacion = 'Disfrutada' THEN DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1
        ELSE 0
    END) AS dias_disfrutados
FROM empleado e
LEFT JOIN vacacion v ON v.id_empleado = e.id_empleado
GROUP BY e.id_empleado, e.nombre, e.apellido
ORDER BY e.apellido, e.nombre;

-- 3. Médicos con mayor cantidad de horas de consulta en la semana.
SELECT
    m.id_medico,
    e.nombre,
    e.apellido,
    SUM(TIME_TO_SEC(TIMEDIFF(h.hora_fin, h.hora_inicio)) / 3600) AS horas_semanales
FROM medico m
JOIN empleado e ON e.id_empleado = m.id_empleado
JOIN horario_consulta h ON h.id_medico = m.id_medico
WHERE h.activo = TRUE
GROUP BY m.id_medico, e.nombre, e.apellido
HAVING horas_semanales = (
    SELECT MAX(horas_totales)
    FROM (
        SELECT SUM(TIME_TO_SEC(TIMEDIFF(h2.hora_fin, h2.hora_inicio)) / 3600) AS horas_totales
        FROM horario_consulta h2
        WHERE h2.activo = TRUE
        GROUP BY h2.id_medico
    ) t
)
ORDER BY e.apellido, e.nombre;

-- 4. Número de sustituciones realizadas por cada médico sustituto.
SELECT
    ms.id_medico,
    e.nombre,
    e.apellido,
    COUNT(s.id_sustitucion) AS sustituciones_realizadas
FROM medico ms
JOIN empleado e ON e.id_empleado = ms.id_empleado
LEFT JOIN sustitucion s ON s.id_medico_sustituto = ms.id_medico
GROUP BY ms.id_medico, e.nombre, e.apellido
ORDER BY sustituciones_realizadas DESC, e.apellido, e.nombre;

-- 5. Número de médicos que están actualmente en sustitución.
SELECT
    COUNT(DISTINCT s.id_medico_reemplazado) AS medicos_actualmente_en_sustitucion
FROM sustitucion s
WHERE CURDATE() BETWEEN DATE(s.fecha_inicio) AND DATE(s.fecha_fin);

-- 6. Horas totales de consulta por médico por día de la semana.
SELECT
    m.id_medico,
    e.nombre,
    e.apellido,
    h.dia_semana,
    SUM(TIME_TO_SEC(TIMEDIFF(h.hora_fin, h.hora_inicio)) / 3600) AS horas_totales
FROM medico m
JOIN empleado e ON e.id_empleado = m.id_empleado
JOIN horario_consulta h ON h.id_medico = m.id_medico
WHERE h.activo = TRUE
GROUP BY m.id_medico, e.nombre, e.apellido, h.dia_semana
ORDER BY e.apellido, e.nombre,
FIELD(h.dia_semana, 'Lunes','Martes','Miercoles','Jueves','Viernes','Sabado','Domingo');

-- 7. Médico con mayor cantidad de pacientes asignados.
SELECT
    m.id_medico,
    e.nombre,
    e.apellido,
    COUNT(p.id_paciente) AS pacientes_asignados
FROM medico m
JOIN empleado e ON e.id_empleado = m.id_empleado
LEFT JOIN paciente p ON p.id_medico_asignado = m.id_medico
GROUP BY m.id_medico, e.nombre, e.apellido
HAVING pacientes_asignados = (
    SELECT MAX(total_asignados)
    FROM (
        SELECT COUNT(*) AS total_asignados
        FROM paciente
        GROUP BY id_medico_asignado
    ) t
)
ORDER BY e.apellido, e.nombre;

-- 8. Empleados con más de 10 días de vacaciones disfrutadas.
SELECT
    e.id_empleado,
    e.nombre,
    e.apellido,
    SUM(DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1) AS dias_disfrutados
FROM empleado e
JOIN vacacion v ON v.id_empleado = e.id_empleado
WHERE v.tipo_vacacion = 'Disfrutada'
GROUP BY e.id_empleado, e.nombre, e.apellido
HAVING dias_disfrutados > 10
ORDER BY dias_disfrutados DESC, e.apellido, e.nombre;

-- 9. Médicos que actualmente están realizando una sustitución.
SELECT DISTINCT
    ms.id_medico,
    e.nombre,
    e.apellido,
    ms.tipo_medico
FROM sustitucion s
JOIN medico ms ON ms.id_medico = s.id_medico_sustituto
JOIN empleado e ON e.id_empleado = ms.id_empleado
WHERE CURDATE() BETWEEN DATE(s.fecha_inicio) AND DATE(s.fecha_fin)
ORDER BY e.apellido, e.nombre;

-- 10. Total de días de vacaciones planificadas y disfrutadas por cada tipo de empleado.
SELECT
    e.tipo_empleado,
    SUM(CASE
        WHEN v.tipo_vacacion = 'Planificada' THEN DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1
        ELSE 0
    END) AS dias_planificados,
    SUM(CASE
        WHEN v.tipo_vacacion = 'Disfrutada' THEN DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1
        ELSE 0
    END) AS dias_disfrutados
FROM empleado e
LEFT JOIN vacacion v ON v.id_empleado = e.id_empleado
GROUP BY e.tipo_empleado
ORDER BY e.tipo_empleado;

-- 11. Total de pacientes por cada tipo de médico.
SELECT
    m.tipo_medico,
    COUNT(p.id_paciente) AS total_pacientes
FROM medico m
LEFT JOIN paciente p ON p.id_medico_asignado = m.id_medico
GROUP BY m.tipo_medico
ORDER BY m.tipo_medico;

-- 12. Número de sustituciones por tipo de médico.
SELECT
    m.tipo_medico,
    COUNT(s.id_sustitucion) AS total_sustituciones
FROM medico m
LEFT JOIN sustitucion s ON s.id_medico_sustituto = m.id_medico
GROUP BY m.tipo_medico
ORDER BY m.tipo_medico;

-- 13. Total de pacientes por médico y por especialidad.
SELECT
    m.id_medico,
    e.nombre,
    e.apellido,
    esp.nombre AS especialidad,
    COUNT(DISTINCT c.id_paciente) AS total_pacientes
FROM consulta c
JOIN medico m ON m.id_medico = c.id_medico
JOIN empleado e ON e.id_empleado = m.id_empleado
JOIN especialidad esp ON esp.id_especialidad = c.id_especialidad
WHERE c.estado = 'Completada'
GROUP BY m.id_medico, e.nombre, e.apellido, esp.nombre
ORDER BY e.apellido, e.nombre, esp.nombre;

-- 14. Empleados y médicos con más de 20 días de vacaciones planificadas.
SELECT
    e.id_empleado,
    e.nombre,
    e.apellido,
    CASE WHEN m.id_medico IS NOT NULL THEN 'Si' ELSE 'No' END AS es_medico,
    SUM(DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1) AS dias_planificados
FROM empleado e
LEFT JOIN medico m ON m.id_empleado = e.id_empleado
JOIN vacacion v ON v.id_empleado = e.id_empleado
WHERE v.tipo_vacacion = 'Planificada'
GROUP BY e.id_empleado, e.nombre, e.apellido, m.id_medico
HAVING dias_planificados > 20
ORDER BY dias_planificados DESC, e.apellido, e.nombre;

-- 15. Total de horas de consulta por especialidad y día de la semana.
SELECT
    esp.nombre AS especialidad,
    h.dia_semana,
    SUM(TIME_TO_SEC(TIMEDIFF(h.hora_fin, h.hora_inicio)) / 3600) AS horas_totales
FROM horario_consulta h
JOIN especialidad esp ON esp.id_especialidad = h.id_especialidad
WHERE h.activo = TRUE
GROUP BY esp.nombre, h.dia_semana
ORDER BY esp.nombre,
FIELD(h.dia_semana, 'Lunes','Martes','Miercoles','Jueves','Viernes','Sabado','Domingo');
