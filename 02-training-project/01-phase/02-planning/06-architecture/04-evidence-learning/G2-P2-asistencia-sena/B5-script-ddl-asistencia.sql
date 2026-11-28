-- ============================================================================
-- B5. SCRIPT SQL DDL Y PRUEBA DE INTEGRIDAD - SISTEMA DE ASISTENCIA SENA
-- Autora (GitHub): @paulaclaros | Ficha: 3413974 | Motor: SQLite 3 / SQL Estandar
-- Coincide 100% con el Modelo Logico (B2) y el Diccionario de Datos (B4)
-- ============================================================================

PRAGMA foreign_keys = ON;

-- 1. Tabla fichas
CREATE TABLE fichas (
    codigo_ficha VARCHAR(15) PRIMARY KEY NOT NULL,
    nombre_programa VARCHAR(120) NOT NULL,
    nivel_formacion VARCHAR(30) NOT NULL DEFAULT 'Tecnologo',
    jornada VARCHAR(20) NOT NULL CHECK (jornada IN ('Diurna', 'Manana', 'Tarde', 'Nocturna', 'Mixta')),
    estado_ficha VARCHAR(20) NOT NULL DEFAULT 'ACTIVA'
);

-- 2. Tabla competencias
CREATE TABLE competencias (
    id_competencia INTEGER PRIMARY KEY AUTOINCREMENT,
    codigo_norma VARCHAR(20) NOT NULL UNIQUE,
    nombre_competencia VARCHAR(180) NOT NULL,
    horas_norma INTEGER NOT NULL CHECK (horas_norma > 0)
);

-- 3. Tabla ficha_competencias (Tabla intermedia N:M)
CREATE TABLE ficha_competencias (
    codigo_ficha VARCHAR(15) NOT NULL,
    id_competencia INTEGER NOT NULL,
    trimestre_programado INTEGER NOT NULL CHECK (trimestre_programado BETWEEN 1 AND 8),
    horas_asignadas INTEGER NOT NULL CHECK (horas_asignadas > 0),
    estado_ejecucion VARCHAR(20) NOT NULL DEFAULT 'EN_CURSO',
    PRIMARY KEY (codigo_ficha, id_competencia),
    FOREIGN KEY (codigo_ficha) REFERENCES fichas(codigo_ficha) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_competencia) REFERENCES competencias(id_competencia) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- 4. Tabla ambientes
CREATE TABLE ambientes (
    id_ambiente INTEGER PRIMARY KEY AUTOINCREMENT,
    codigo_ambiente VARCHAR(20) NOT NULL UNIQUE,
    nombre_ambiente VARCHAR(100) NOT NULL,
    sede VARCHAR(80) NOT NULL,
    capacidad INTEGER NOT NULL CHECK (capacidad BETWEEN 5 AND 100)
);

-- 5. Tabla usuarios (con relacion recursiva id_supervisor)
CREATE TABLE usuarios (
    id_usuario INTEGER PRIMARY KEY AUTOINCREMENT,
    documento VARCHAR(20) NOT NULL UNIQUE,
    correo VARCHAR(120) NOT NULL UNIQUE,
    nombre_completo VARCHAR(120) NOT NULL,
    password_hash VARCHAR(128) NOT NULL,
    password_salt VARCHAR(64) NOT NULL,
    rol VARCHAR(20) NOT NULL CHECK (rol IN ('instructor', 'aprendiz', 'coordinador')),
    codigo_ficha VARCHAR(15) NULL,
    id_supervisor INTEGER NULL,
    activo INTEGER NOT NULL DEFAULT 1 CHECK (activo IN (0, 1)),
    fecha_creacion DATETIME NOT NULL,
    FOREIGN KEY (codigo_ficha) REFERENCES fichas(codigo_ficha) ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (id_supervisor) REFERENCES usuarios(id_usuario) ON DELETE SET NULL ON UPDATE CASCADE
);

-- 6. Tabla telefonos_usuario (Transformacion atributo multivaluado)
CREATE TABLE telefonos_usuario (
    id_usuario INTEGER NOT NULL,
    numero_telefono VARCHAR(20) NOT NULL,
    tipo_telefono VARCHAR(15) NOT NULL DEFAULT 'MOVIL',
    es_principal INTEGER NOT NULL DEFAULT 1 CHECK (es_principal IN (0, 1)),
    PRIMARY KEY (id_usuario, numero_telefono),
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE CASCADE ON UPDATE CASCADE
);

-- 7. Tabla sesiones_asistencia
CREATE TABLE sesiones_asistencia (
    id_sesion INTEGER PRIMARY KEY AUTOINCREMENT,
    codigo_sesion VARCHAR(30) NOT NULL UNIQUE,
    token_qr_actual VARCHAR(80) NOT NULL UNIQUE,
    token_qr_anterior VARCHAR(80) NULL,
    segundos_rotacion_qr INTEGER NOT NULL DEFAULT 20 CHECK (segundos_rotacion_qr >= 10),
    codigo_ficha VARCHAR(15) NOT NULL,
    id_competencia INTEGER NOT NULL,
    id_ambiente INTEGER NOT NULL,
    id_instructor INTEGER NOT NULL,
    tema_sesion VARCHAR(150) NOT NULL,
    estado_sesion VARCHAR(15) NOT NULL CHECK (estado_sesion IN ('ACTIVA', 'CERRADA')),
    minutos_vigencia INTEGER NOT NULL DEFAULT 15 CHECK (minutos_vigencia BETWEEN 5 AND 240),
    fecha_apertura DATETIME NOT NULL,
    fecha_expiracion DATETIME NOT NULL,
    FOREIGN KEY (codigo_ficha) REFERENCES fichas(codigo_ficha) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (id_competencia) REFERENCES competencias(id_competencia) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (id_ambiente) REFERENCES ambientes(id_ambiente) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (id_instructor) REFERENCES usuarios(id_usuario) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- 8. Tabla asistencias (Tabla asociativa N:M con restriccion UNIQUE anti-duplicados)
CREATE TABLE asistencias (
    id_asistencia INTEGER PRIMARY KEY AUTOINCREMENT,
    id_sesion INTEGER NOT NULL,
    id_aprendiz INTEGER NOT NULL,
    id_registrado_por INTEGER NULL,
    estado_asistencia VARCHAR(15) NOT NULL CHECK (estado_asistencia IN ('PRESENTE', 'TARDANZA', 'AUSENTE', 'EXCUSADO')),
    metodo_registro VARCHAR(10) NOT NULL CHECK (metodo_registro IN ('QR', 'MANUAL')),
    observacion VARCHAR(250) NOT NULL DEFAULT '',
    codigo_comprobante VARCHAR(35) NOT NULL UNIQUE,
    fecha_hora_registro DATETIME NOT NULL,
    UNIQUE (id_sesion, id_aprendiz),
    FOREIGN KEY (id_sesion) REFERENCES sesiones_asistencia(id_sesion) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_aprendiz) REFERENCES usuarios(id_usuario) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_registrado_por) REFERENCES usuarios(id_usuario) ON DELETE SET NULL ON UPDATE CASCADE
);

-- 9. Tabla excusas_soporte (Entidad debil dependiente de asistencias)
CREATE TABLE excusas_soporte (
    id_asistencia INTEGER NOT NULL,
    num_secuencia INTEGER NOT NULL CHECK (num_secuencia >= 1),
    tipo_excusa VARCHAR(30) NOT NULL CHECK (tipo_excusa IN ('MEDICA', 'CALAMIDAD', 'INSTITUCIONAL')),
    entidad_emisora VARCHAR(100) NOT NULL,
    referencia_documento VARCHAR(60) NOT NULL,
    fecha_emision DATE NOT NULL,
    estado_revision VARCHAR(20) NOT NULL DEFAULT 'APROBADA',
    PRIMARY KEY (id_asistencia, num_secuencia),
    FOREIGN KEY (id_asistencia) REFERENCES asistencias(id_asistencia) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Datos de prueba para verificar integridad referencial y restricciones
INSERT INTO fichas VALUES ('3413974', 'Tecnologo en Analisis y Desarrollo de Software', 'Tecnologo', 'Diurna', 'ACTIVA');
INSERT INTO competencias (codigo_norma, nombre_competencia, horas_norma) VALUES ('220501095', 'Disenar la solucion de software', 140);
INSERT INTO ficha_competencias VALUES ('3413974', 1, 3, 140, 'EN_CURSO');
INSERT INTO ambientes (codigo_ambiente, nombre_ambiente, sede, capacidad) VALUES ('AMB-301', 'Ambiente 301 - Sistemas', 'Sede CIES', 35);
INSERT INTO usuarios (documento, correo, nombre_completo, password_hash, password_salt, rol, codigo_ficha, id_supervisor, activo, fecha_creacion)
VALUES ('1001', 'instructor.adso@sena.edu.co', 'Instructor Titular ADSO', '8f9d2a1b4c5e6f7a8b9c0d1e2f3a4b5c', 'salt_scrypt_01', 'instructor', '3413974', NULL, 1, '2026-11-27T08:00:00Z');
INSERT INTO usuarios (documento, correo, nombre_completo, password_hash, password_salt, rol, codigo_ficha, id_supervisor, activo, fecha_creacion)
VALUES ('2002', 'aprendiz.adso@soy.sena.edu.co', 'Aprendiz Ficha 3413974', '7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d', 'salt_scrypt_02', 'aprendiz', '3413974', 1, 1, '2026-11-27T08:05:00Z');
INSERT INTO telefonos_usuario VALUES (2, '3105550199', 'MOVIL', 1);
INSERT INTO sesiones_asistencia (codigo_sesion, token_qr_actual, token_qr_anterior, segundos_rotacion_qr, codigo_ficha, id_competencia, id_ambiente, id_instructor, tema_sesion, estado_sesion, minutos_vigencia, fecha_apertura, fecha_expiracion)
VALUES ('SES-3413974-01', 'SENA-QR-3413974-TK01', NULL, 20, '3413974', 1, 1, 1, 'Modelado Logico y Normalizacion 3FN', 'ACTIVA', 20, '2026-11-27T18:00:00Z', '2026-11-27T18:20:00Z');
INSERT INTO asistencias (id_sesion, id_aprendiz, id_registrado_por, estado_asistencia, metodo_registro, observacion, codigo_comprobante, fecha_hora_registro)
VALUES (1, 2, 1, 'EXCUSADO', 'MANUAL', 'Incapacidad medica verificada por instructor', 'REC-3413974-0001', '2026-11-27T18:10:00Z');
INSERT INTO excusas_soporte VALUES (1, 1, 'MEDICA', 'EPS Sanitas', 'INC-2026-99412', '2026-11-27', 'APROBADA');
