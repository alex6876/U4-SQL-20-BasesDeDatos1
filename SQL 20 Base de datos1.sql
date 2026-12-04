CREATE DATABASE IF NOT EXISTS coworking_espacios_3fn;
USE coworking_espacios_3fn;

CREATE TABLE Miembro (
    id_DNI VARCHAR(20) PRIMARY KEY,
    id_tarjeta_RFID VARCHAR(40) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    Empresa VARCHAR(120),
    correo_electronico VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE Control_de_Acceso (
    id_fichaje VARCHAR(30) PRIMARY KEY,
    fecha_y_hora DATETIME NOT NULL,
    sentido_del_movimiento VARCHAR(30) NOT NULL,
    id_tarjeta_RFID VARCHAR(40) NOT NULL,
    CONSTRAINT fk_acceso_tarjeta
        FOREIGN KEY (id_tarjeta_RFID) REFERENCES Miembro(id_tarjeta_RFID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Espacio_Trabajo (
    id_Codigo_espacio VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo_de_espacio VARCHAR(60) NOT NULL,
    capacidad_maxima INT NOT NULL,
    tarifa_x_hora DECIMAL(10, 2) NOT NULL,
    tarifa_por_jornada DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Reserva (
    id_reserva VARCHAR(30) PRIMARY KEY,
    fecha_de_uso DATE NOT NULL,
    hora_de_inicio TIME NOT NULL,
    dias INT NOT NULL,
    hora_de_fin TIME NOT NULL,
    id_Codigo_espacio VARCHAR(30) NOT NULL,
    id_DNI VARCHAR(20) NOT NULL,
    CONSTRAINT fk_reserva_espacio
        FOREIGN KEY (id_Codigo_espacio) REFERENCES Espacio_Trabajo(id_Codigo_espacio)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_reserva_miembro
        FOREIGN KEY (id_DNI) REFERENCES Miembro(id_DNI)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Consumo (
    id_consumo VARCHAR(30) PRIMARY KEY,
    fecha DATE NOT NULL,
    descripcion VARCHAR(180) NOT NULL,
    cantidad INT NOT NULL,
    costo DECIMAL(10, 2) NOT NULL,
    id_DNI VARCHAR(20) NOT NULL,
    CONSTRAINT fk_consumo_miembro
        FOREIGN KEY (id_DNI) REFERENCES Miembro(id_DNI)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Miembro (id_DNI, id_tarjeta_RFID, nombre, Empresa, correo_electronico) VALUES
    ('36111222', 'RFID-001', 'Lucia Paz', 'Andes Tech', 'lucia.paz@mail.com'),
    ('39444555', 'RFID-002', 'Mateo Ruiz', 'Estudio Sur', 'mateo.ruiz@mail.com');

INSERT INTO Control_de_Acceso (id_fichaje, fecha_y_hora, sentido_del_movimiento, id_tarjeta_RFID) VALUES
    ('FCH-100', '2026-12-04 08:55:00', 'Ingreso', 'RFID-001'),
    ('FCH-101', '2026-12-04 09:10:00', 'Ingreso', 'RFID-002');

INSERT INTO Espacio_Trabajo (id_Codigo_espacio, nombre, tipo_de_espacio, capacidad_maxima, tarifa_x_hora, tarifa_por_jornada) VALUES
    ('ESP-01', 'Sala Reuniones A', 'Sala Reuniones', 10, 18000.00, 110000.00),
    ('ESP-02', 'Escritorio Flexible 12', 'Escritorio Compartido', 1, 6500.00, 38000.00);

INSERT INTO Reserva (id_reserva, fecha_de_uso, hora_de_inicio, dias, hora_de_fin, id_Codigo_espacio, id_DNI) VALUES
    ('RSV-201', '2026-12-04', '10:00:00', 1, '13:00:00', 'ESP-01', '36111222'),
    ('RSV-202', '2026-12-04', '09:00:00', 1, '17:00:00', 'ESP-02', '39444555');

INSERT INTO Consumo (id_consumo, fecha, descripcion, cantidad, costo, id_DNI) VALUES
    ('CNS-501', '2026-12-04', 'Cafe en barra', 2, 5000.00, '36111222'),
    ('CNS-502', '2026-12-04', 'Impresiones A4', 15, 3000.00, '39444555');

SELECT * FROM Espacio_Trabajo;

SELECT
    id_reserva AS reserva,
    fecha_de_uso AS fecha,
    hora_de_inicio AS inicio,
    hora_de_fin AS fin,
    id_Codigo_espacio AS espacio
FROM Reserva;

SELECT DISTINCT tipo_de_espacio
FROM Espacio_Trabajo;

SELECT id_Codigo_espacio, nombre, tipo_de_espacio, capacidad_maxima, tarifa_x_hora
FROM Espacio_Trabajo
WHERE capacidad_maxima >= 1 AND tarifa_x_hora <= 20000.00;

SELECT id_DNI, nombre, Empresa, correo_electronico
FROM Miembro
WHERE correo_electronico LIKE '%@mail.com';

SELECT id_consumo, fecha, descripcion, costo
FROM Consumo
WHERE descripcion IS NOT NULL;

SELECT id_Codigo_espacio, nombre, tarifa_por_jornada
FROM Espacio_Trabajo
ORDER BY tarifa_por_jornada DESC, nombre ASC;

SELECT id_consumo, fecha, cantidad, costo
FROM Consumo
ORDER BY costo DESC, fecha DESC;

UPDATE Espacio_Trabajo
SET tarifa_x_hora = 19500.00
WHERE id_Codigo_espacio = 'ESP-01';

UPDATE Consumo
SET cantidad = 3, costo = 7500.00
WHERE id_consumo = 'CNS-501';

DELETE FROM Consumo
WHERE id_consumo = 'CNS-502';