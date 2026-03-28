-- =========================================================
-- MediSistema - ddl.sql
-- Definición completa de la estructura de la base de datos
-- Compatible con MySQL 8+
-- =========================================================

DROP DATABASE IF EXISTS medisistema_examen;
CREATE DATABASE medisistema_examen CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE medisistema_examen;

-- ---------------------------------------------------------
-- Tabla: empleado
-- Contiene a todo el personal del centro de salud.
-- Los médicos también son empleados.
-- ---------------------------------------------------------
CREATE TABLE empleado (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    numero_documento VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(60) NOT NULL,
    apellido VARCHAR(60) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    fecha_contratacion DATE NOT NULL,
    telefono VARCHAR(20),
    correo VARCHAR(120) UNIQUE,
    tipo_empleado ENUM('Medico','Administrativo','Enfermeria','Apoyo') NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

-- ---------------------------------------------------------
-- Tabla: medico
-- Subtipo de empleado.
-- Controla el tipo de médico: titular, interino o sustituto.
-- ---------------------------------------------------------
CREATE TABLE medico (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL UNIQUE,
    registro_profesional VARCHAR(30) NOT NULL UNIQUE,
    tipo_medico ENUM('Titular','Interino','Sustituto') NOT NULL,
    fecha_inicio_practica DATE NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_medico_empleado
        FOREIGN KEY (id_empleado) REFERENCES empleado(id_empleado)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ---------------------------------------------------------
-- Tabla: especialidad
-- Especialidades médicas del centro de salud.
-- ---------------------------------------------------------
CREATE TABLE especialidad (
    id_especialidad INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL UNIQUE
);

-- ---------------------------------------------------------
-- Tabla: medico_especialidad
-- Relación N:M entre médicos y especialidades.
-- ---------------------------------------------------------
CREATE TABLE medico_especialidad (
    id_medico INT NOT NULL,
    id_especialidad INT NOT NULL,
    PRIMARY KEY (id_medico, id_especialidad),
    CONSTRAINT fk_medico_especialidad_medico
        FOREIGN KEY (id_medico) REFERENCES medico(id_medico)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_medico_especialidad_especialidad
        FOREIGN KEY (id_especialidad) REFERENCES especialidad(id_especialidad)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ---------------------------------------------------------
-- Tabla: paciente
-- Cada paciente puede tener un médico asignado.
-- Esto permite responder consultas sobre pacientes asignados.
-- ---------------------------------------------------------
CREATE TABLE paciente (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    numero_documento VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(60) NOT NULL,
    apellido VARCHAR(60) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    telefono VARCHAR(20),
    correo VARCHAR(120) UNIQUE,
    id_medico_asignado INT NOT NULL,
    fecha_registro DATE NOT NULL DEFAULT (CURRENT_DATE),
    CONSTRAINT fk_paciente_medico_asignado
        FOREIGN KEY (id_medico_asignado) REFERENCES medico(id_medico)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ---------------------------------------------------------
-- Tabla: horario_consulta
-- Horarios semanales programados por médico y especialidad.
-- Base para calcular horas por día y por semana.
-- ---------------------------------------------------------
CREATE TABLE horario_consulta (
    id_horario INT AUTO_INCREMENT PRIMARY KEY,
    id_medico INT NOT NULL,
    id_especialidad INT NOT NULL,
    dia_semana ENUM('Lunes','Martes','Miercoles','Jueves','Viernes','Sabado','Domingo') NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    consultorio VARCHAR(20) NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_horario_horas_validas CHECK (hora_fin > hora_inicio),
    CONSTRAINT fk_horario_medico
        FOREIGN KEY (id_medico) REFERENCES medico(id_medico)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_horario_especialidad
        FOREIGN KEY (id_especialidad) REFERENCES especialidad(id_especialidad)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ---------------------------------------------------------
-- Tabla: consulta
-- Registro de atenciones realizadas.
-- Base para pacientes atendidos y estadísticas por médico.
-- ---------------------------------------------------------
CREATE TABLE consulta (
    id_consulta INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_medico INT NOT NULL,
    id_especialidad INT NOT NULL,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NOT NULL,
    estado ENUM('Programada','Completada','Cancelada') NOT NULL,
    observaciones VARCHAR(255),
    CONSTRAINT chk_consulta_fechas_validas CHECK (fecha_fin > fecha_inicio),
    CONSTRAINT fk_consulta_paciente
        FOREIGN KEY (id_paciente) REFERENCES paciente(id_paciente)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_consulta_medico
        FOREIGN KEY (id_medico) REFERENCES medico(id_medico)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_consulta_especialidad
        FOREIGN KEY (id_especialidad) REFERENCES especialidad(id_especialidad)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ---------------------------------------------------------
-- Tabla: vacacion
-- Registra vacaciones planificadas y disfrutadas para empleados.
-- Los médicos también quedan cubiertos por pertenecer a empleado.
-- ---------------------------------------------------------
CREATE TABLE vacacion (
    id_vacacion INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    tipo_vacacion ENUM('Planificada','Disfrutada') NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    estado ENUM('Registrada','Aprobada','Tomada') NOT NULL,
    observaciones VARCHAR(255),
    CONSTRAINT chk_vacacion_fechas_validas CHECK (fecha_fin >= fecha_inicio),
    CONSTRAINT fk_vacacion_empleado
        FOREIGN KEY (id_empleado) REFERENCES empleado(id_empleado)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ---------------------------------------------------------
-- Tabla: sustitucion
-- Registra los periodos en los que un médico sustituto o interino
-- cubre a otro médico.
-- ---------------------------------------------------------
CREATE TABLE sustitucion (
    id_sustitucion INT AUTO_INCREMENT PRIMARY KEY,
    id_medico_reemplazado INT NOT NULL,
    id_medico_sustituto INT NOT NULL,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NOT NULL,
    motivo VARCHAR(120) NOT NULL,
    estado ENUM('Programada','En curso','Finalizada') NOT NULL,
    CONSTRAINT chk_sustitucion_fechas_validas CHECK (fecha_fin > fecha_inicio),
    CONSTRAINT chk_sustitucion_medicos_distintos CHECK (id_medico_reemplazado <> id_medico_sustituto),
    CONSTRAINT fk_sustitucion_medico_reemplazado
        FOREIGN KEY (id_medico_reemplazado) REFERENCES medico(id_medico)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_sustitucion_medico_sustituto
        FOREIGN KEY (id_medico_sustituto) REFERENCES medico(id_medico)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
