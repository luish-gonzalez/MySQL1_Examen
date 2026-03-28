-- =========================================================
-- MediSistema - inserts.sql
-- Datos de prueba realistas
-- Mínimo 10 registros por tabla
-- =========================================================

USE medisistema_examen;

-- ---------------------------------------------------------
-- empleado (12 registros)
-- ---------------------------------------------------------
INSERT INTO empleado
(numero_documento, nombre, apellido, fecha_nacimiento, fecha_contratacion, telefono, correo, tipo_empleado, activo)
VALUES
('1001001', 'Laura', 'Gomez', '1982-03-15', '2012-01-10', '3001001001', 'laura.gomez@medisistema.com', 'Medico', TRUE),
('1001002', 'Carlos', 'Martinez', '1978-07-21', '2010-05-18', '3001001002', 'carlos.martinez@medisistema.com', 'Medico', TRUE),
('1001003', 'Ana', 'Rodriguez', '1986-11-30', '2015-09-01', '3001001003', 'ana.rodriguez@medisistema.com', 'Medico', TRUE),
('1001004', 'Jorge', 'Perez', '1980-01-12', '2011-02-14', '3001001004', 'jorge.perez@medisistema.com', 'Medico', TRUE),
('1001005', 'Sofia', 'Ramirez', '1990-06-09', '2018-04-20', '3001001005', 'sofia.ramirez@medisistema.com', 'Medico', TRUE),
('1001006', 'Miguel', 'Torres', '1984-04-25', '2014-08-11', '3001001006', 'miguel.torres@medisistema.com', 'Medico', TRUE),
('1001007', 'Paula', 'Castro', '1988-12-02', '2017-03-07', '3001001007', 'paula.castro@medisistema.com', 'Medico', TRUE),
('1001008', 'Daniel', 'Herrera', '1991-09-14', '2019-10-01', '3001001008', 'daniel.herrera@medisistema.com', 'Medico', TRUE),
('1001009', 'Natalia', 'Vargas', '1987-05-05', '2016-06-16', '3001001009', 'natalia.vargas@medisistema.com', 'Medico', TRUE),
('1001010', 'Andres', 'Morales', '1983-08-18', '2013-12-09', '3001001010', 'andres.morales@medisistema.com', 'Medico', TRUE),
('1001011', 'Elena', 'Suarez', '1992-02-22', '2020-01-15', '3001001011', 'elena.suarez@medisistema.com', 'Enfermeria', TRUE),
('1001012', 'Ricardo', 'Lopez', '1985-10-10', '2016-11-03', '3001001012', 'ricardo.lopez@medisistema.com', 'Administrativo', TRUE);

-- ---------------------------------------------------------
-- medico (10 registros)
-- ---------------------------------------------------------
INSERT INTO medico
(id_empleado, registro_profesional, tipo_medico, fecha_inicio_practica, activo)
VALUES
(1, 'RM-1001', 'Titular', '2012-01-10', TRUE),
(2, 'RM-1002', 'Titular', '2010-05-18', TRUE),
(3, 'RM-1003', 'Titular', '2015-09-01', TRUE),
(4, 'RM-1004', 'Interino', '2011-02-14', TRUE),
(5, 'RM-1005', 'Sustituto', '2018-04-20', TRUE),
(6, 'RM-1006', 'Sustituto', '2014-08-11', TRUE),
(7, 'RM-1007', 'Titular', '2017-03-07', TRUE),
(8, 'RM-1008', 'Interino', '2019-10-01', TRUE),
(9, 'RM-1009', 'Sustituto', '2016-06-16', TRUE),
(10, 'RM-1010', 'Titular', '2013-12-09', TRUE);

-- ---------------------------------------------------------
-- especialidad (10 registros)
-- ---------------------------------------------------------
INSERT INTO especialidad (nombre) VALUES
('Medicina General'),
('Pediatria'),
('Cardiologia'),
('Dermatologia'),
('Ginecologia'),
('Neurologia'),
('Traumatologia'),
('Oftalmologia'),
('Psiquiatria'),
('Endocrinologia');

-- ---------------------------------------------------------
-- medico_especialidad (12 registros)
-- ---------------------------------------------------------
INSERT INTO medico_especialidad (id_medico, id_especialidad) VALUES
(1, 1),
(2, 3),
(3, 2),
(4, 1),
(5, 4),
(6, 5),
(7, 6),
(8, 7),
(9, 8),
(10, 9),
(1, 10),
(2, 1);

-- ---------------------------------------------------------
-- paciente (12 registros)
-- ---------------------------------------------------------
INSERT INTO paciente
(numero_documento, nombre, apellido, fecha_nacimiento, telefono, correo, id_medico_asignado, fecha_registro)
VALUES
('2002001', 'Mariana', 'Diaz', '2001-01-15', '3102002001', 'mariana.diaz@email.com', 1, '2026-01-10'),
('2002002', 'Felipe', 'Rojas', '1998-03-20', '3102002002', 'felipe.rojas@email.com', 1, '2026-01-12'),
('2002003', 'Camila', 'Mendoza', '2012-07-08', '3102002003', 'camila.mendoza@email.com', 3, '2026-01-15'),
('2002004', 'Julian', 'Serrano', '1989-09-11', '3102002004', 'julian.serrano@email.com', 2, '2026-01-18'),
('2002005', 'Valentina', 'Ruiz', '1995-12-28', '3102002005', 'valentina.ruiz@email.com', 2, '2026-01-19'),
('2002006', 'Mateo', 'Ortega', '2018-05-02', '3102002006', 'mateo.ortega@email.com', 3, '2026-01-22'),
('2002007', 'Isabella', 'Pardo', '1977-04-14', '3102002007', 'isabella.pardo@email.com', 4, '2026-01-25'),
('2002008', 'Samuel', 'Acosta', '1969-06-30', '3102002008', 'samuel.acosta@email.com', 7, '2026-01-28'),
('2002009', 'Lucia', 'Peña', '1984-02-16', '3102002009', 'lucia.pena@email.com', 10, '2026-02-01'),
('2002010', 'Gabriel', 'Mejia', '1991-11-03', '3102002010', 'gabriel.mejia@email.com', 10, '2026-02-03'),
('2002011', 'Daniela', 'Cruz', '2005-08-09', '3102002011', 'daniela.cruz@email.com', 5, '2026-02-05'),
('2002012', 'Esteban', 'Gil', '1999-10-19', '3102002012', 'esteban.gil@email.com', 6, '2026-02-08');

-- ---------------------------------------------------------
-- horario_consulta (14 registros)
-- ---------------------------------------------------------
INSERT INTO horario_consulta
(id_medico, id_especialidad, dia_semana, hora_inicio, hora_fin, consultorio, activo)
VALUES
(1, 1, 'Lunes',     '08:00:00', '12:00:00', 'C101', TRUE),
(1, 10,'Miercoles', '13:00:00', '17:00:00', 'C102', TRUE),
(2, 3, 'Martes',    '08:00:00', '13:00:00', 'C201', TRUE),
(2, 1, 'Jueves',    '14:00:00', '18:00:00', 'C202', TRUE),
(3, 2, 'Lunes',     '07:00:00', '12:00:00', 'C301', TRUE),
(4, 1, 'Viernes',   '08:00:00', '14:00:00', 'C103', TRUE),
(5, 4, 'Martes',    '09:00:00', '15:00:00', 'C401', TRUE),
(6, 5, 'Miercoles', '08:00:00', '14:00:00', 'C501', TRUE),
(7, 6, 'Jueves',    '09:00:00', '13:00:00', 'C601', TRUE),
(8, 7, 'Viernes',   '07:00:00', '12:00:00', 'C701', TRUE),
(9, 8, 'Sabado',    '08:00:00', '12:00:00', 'C801', TRUE),
(10,9, 'Lunes',     '13:00:00', '18:00:00', 'C901', TRUE),
(3, 2, 'Jueves',    '13:00:00', '17:00:00', 'C302', TRUE),
(7, 6, 'Martes',    '14:00:00', '18:00:00', 'C602', TRUE);

-- ---------------------------------------------------------
-- consulta (15 registros)
-- ---------------------------------------------------------
INSERT INTO consulta
(id_paciente, id_medico, id_especialidad, fecha_inicio, fecha_fin, estado, observaciones)
VALUES
(1, 1, 1,  '2026-03-23 08:00:00', '2026-03-23 08:30:00', 'Completada', 'Control general'),
(2, 1, 1,  '2026-03-23 08:40:00', '2026-03-23 09:10:00', 'Completada', 'Dolor abdominal leve'),
(3, 3, 2,  '2026-03-23 09:00:00', '2026-03-23 09:30:00', 'Completada', 'Control pediatrico'),
(4, 2, 3,  '2026-03-24 08:00:00', '2026-03-24 08:45:00', 'Completada', 'Control cardiologico'),
(5, 2, 3,  '2026-03-24 09:00:00', '2026-03-24 09:50:00', 'Completada', 'Electrocardiograma'),
(6, 3, 2,  '2026-03-24 10:00:00', '2026-03-24 10:25:00', 'Completada', 'Vacunacion'),
(7, 4, 1,  '2026-03-25 08:15:00', '2026-03-25 08:45:00', 'Completada', 'Consulta general'),
(8, 7, 6,  '2026-03-25 09:00:00', '2026-03-25 09:40:00', 'Completada', 'Valoracion neurologica'),
(9, 10, 9, '2026-03-25 13:00:00', '2026-03-25 13:50:00', 'Completada', 'Seguimiento psiquiatrico'),
(10,10, 9, '2026-03-25 14:00:00', '2026-03-25 14:45:00', 'Completada', 'Control de ansiedad'),
(11,5, 4,  '2026-03-26 09:10:00', '2026-03-26 09:40:00', 'Completada', 'Revision dermatologica'),
(12,6, 5,  '2026-03-26 08:30:00', '2026-03-26 09:15:00', 'Completada', 'Control ginecologico'),
(1, 1, 10, '2026-03-26 13:10:00', '2026-03-26 13:50:00', 'Completada', 'Control endocrino'),
(4, 2, 1,  '2026-03-27 14:00:00', '2026-03-27 14:30:00', 'Programada', 'Medicina general'),
(6, 3, 2,  '2026-03-27 13:00:00', '2026-03-27 13:30:00', 'Programada', 'Consulta pediatrica');

-- ---------------------------------------------------------
-- vacacion (12 registros)
-- ---------------------------------------------------------
INSERT INTO vacacion
(id_empleado, tipo_vacacion, fecha_inicio, fecha_fin, estado, observaciones)
VALUES
(1, 'Planificada', '2026-06-01', '2026-06-15', 'Aprobada',   'Vacaciones mitad de año'),
(1, 'Disfrutada',  '2025-12-01', '2025-12-10', 'Tomada',     'Vacaciones fin de año'),
(2, 'Planificada', '2026-07-01', '2026-07-22', 'Aprobada',   'Descanso anual'),
(2, 'Disfrutada',  '2025-08-01', '2025-08-12', 'Tomada',     'Vacaciones acumuladas'),
(3, 'Planificada', '2026-04-10', '2026-04-20', 'Registrada', 'Planificacion trimestral'),
(3, 'Disfrutada',  '2025-11-05', '2025-11-18', 'Tomada',     'Descanso medico'),
(4, 'Planificada', '2026-05-01', '2026-05-25', 'Aprobada',   'Vacaciones extensas'),
(5, 'Disfrutada',  '2025-10-01', '2025-10-16', 'Tomada',     'Vacaciones sustituto'),
(6, 'Planificada', '2026-08-03', '2026-08-18', 'Registrada', 'Receso familiar'),
(7, 'Disfrutada',  '2025-09-15', '2025-09-30', 'Tomada',     'Descanso neurologia'),
(11,'Planificada', '2026-04-01', '2026-04-14', 'Aprobada',   'Vacaciones enfermeria'),
(12,'Disfrutada',  '2025-07-10', '2025-07-25', 'Tomada',     'Vacaciones administrativo');

-- ---------------------------------------------------------
-- sustitucion (10 registros)
-- ---------------------------------------------------------
INSERT INTO sustitucion
(id_medico_reemplazado, id_medico_sustituto, fecha_inicio, fecha_fin, motivo, estado)
VALUES
(1, 5, '2026-03-20 08:00:00', '2026-03-31 18:00:00', 'Vacaciones', 'En curso'),
(2, 6, '2026-03-15 08:00:00', '2026-03-28 18:00:00', 'Incapacidad', 'En curso'),
(3, 9, '2026-02-01 08:00:00', '2026-02-10 18:00:00', 'Congreso medico', 'Finalizada'),
(4, 5, '2026-01-10 08:00:00', '2026-01-20 18:00:00', 'Licencia', 'Finalizada'),
(7, 6, '2026-03-01 08:00:00', '2026-03-12 18:00:00', 'Vacaciones', 'Finalizada'),
(10,9, '2026-03-24 08:00:00', '2026-04-05 18:00:00', 'Capacitacion', 'En curso'),
(3, 5, '2026-04-10 08:00:00', '2026-04-20 18:00:00', 'Vacaciones', 'Programada'),
(8, 6, '2026-02-15 08:00:00', '2026-02-22 18:00:00', 'Cirugia', 'Finalizada'),
(1, 9, '2025-12-01 08:00:00', '2025-12-10 18:00:00', 'Vacaciones', 'Finalizada'),
(2, 5, '2026-04-01 08:00:00', '2026-04-12 18:00:00', 'Vacaciones', 'Programada');
