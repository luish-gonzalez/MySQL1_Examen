create database if not exists MediSistemaExamen;
use MediSistemaExamen;

create table if not exists empleado (
	id_empleado int auto_increment primary key,
	nombre varchar(100) not null,
	apellido varchar(100) not null,
	cargo varchar(100) not null
);

create table if not exists medico (
	id_medico int auto_increment primary key,
	nombre varchar(100) not null,
	apellido varchar(100) not null,
	cargo enum('Titular', 'Interino', 'Sustituto') not null
);

create table if not exists paciente (
	id_paciente int auto_increment primary key,
	nombre varchar(100) not null,
	apellido varchar(100) not null,
	documento varchar(50) not null
);

create table if not exists consulta (
	id_consulta int auto_increment primary key,
	id_paciente int not null,
	id_medico int not null,
	fecha_inicio date not null,
	fecha_fin date,
	foreign key(id_medico) references medico(id_medico),
	foreign key(id_paciente) references paciente(id_paciente)
);

create table if not exists especialidad (
	id_especialidad int auto_increment primary key,
	nombre varchar(100) not null	
);

create table if not exists medico_especialidad (
	id_medico int not null,
	id_especialidad int not null,
	primary key(id_medico, id_especialidad),
	foreign key(id_medico) references medico(id_medico),
	foreign key(id_especialidad) references especialidad(id_especialidad)	
);

create table if not exists vacacion (
	id_vacacion int auto_increment primary key,
	id_medico int not null,
	id_empleado int not null,
	fecha_inicio date not null,
	fecha_fin date not null,
	estado enum('Planificada', 'En vacaciones','Disfrutada') not null,
	foreign key(id_medico) references medico(id_medico),
	foreign key(id_empleado) references empleado(id_empleado)
);

create table if not exists sustitucion (
	id_sustitucion int auto_increment primary key,
	id_medico int not null,
	fecha_inicio date not null,
	fecha_fin date not null,
	estado enum('Sustituido', 'Sustituto'),
	foreign key(id_medico) references medico(id_medico)
);