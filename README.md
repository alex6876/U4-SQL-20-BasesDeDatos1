<img width="286" height="74" alt="Captura de pantalla 2026-12-04 132028" src="https://github.com/user-attachments/assets/bf31693c-32b9-4e7b-b16f-fca1dc9040d4" />

# Gestion de Espacios de Trabajo, Miembros, Control de Acceso, Reservas y Consumos en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** elaborado a partir del proceso de normalizacion (0FN, 1FN, 2FN y 3FN) aplicado a un sistema de coworking y espacios de trabajo que administra miembros, identificacion por tarjeta RFID, control de acceso, espacios de trabajo, reservas y consumos.

## En Que Consiste el Trabajo

El trabajo consiste en transformar el modelo de datos desnormalizado en un esquema relacional en **Tercera Forma Normal (3FN)** e implementarlo en SQL para definir la estructura y manipular los registros del sistema:

- **Definicion de estructura (DDL):** Creacion de la base de datos `coworking_espacios_3fn` y de sus 5 tablas (`Miembro`, `Control_de_Acceso`, `Espacio_Trabajo`, `Reserva` y `Consumo`), estableciendo claves primarias (`PK`), claves foraneas (`FK`), restricciones `UNIQUE` y `NOT NULL`, y reglas `ON UPDATE` y `ON DELETE` para resguardar la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre miembros registrados, tarjetas RFID, fichajes de ingreso/egreso, salas o escritorios disponibles, reservas programadas y consumos asociados.
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de registros con seleccion de columnas, alias (`AS`), valores unicos (`DISTINCT`), condiciones logicas (`AND`), busqueda por patrones (`LIKE`), comprobacion de nulos (`IS NOT NULL`) y ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion controlada de tarifas por hora en espacios de trabajo y cantidades/costos en consumos, y eliminacion puntual de registros en `Consumo` manteniendo la coherencia del modelo.

