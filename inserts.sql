INSERT into paciente (nombre, apellido, documento) values
('Carlos', 'Perez', '1001'),
('Maria', 'Gonzalez', '1002'),
('Pedro', 'Castillo', '1003');

INSERT into empleado (nombre, apellido, cargo) values
('Juan', 'Gamboa', 'Mensajero'),
('Yineth', 'Sandoval', 'Secretaria'),
('Carlos', 'Rueda', 'Gerente');

INSERT into medico (nombre, apellido, cargo) values
('Brayan', 'Espinoza', 'Titular'),
('Andres', 'Corzo', 'Interino'),
('Victor', 'Mayarino', 'Sustituto');

INSERT into especialidad (nombre) values
('Peditria'),
('Oncologia'),
('Ginecologia');

INSERT into medico_especialidad (id_medico, id_especialidad) values
(1,2),
(2,3),
(3,1);

INSERT into consulta (id_paciente, id_medico, fecha_inicio, fecha_fin) values
