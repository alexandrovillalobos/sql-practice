-- Hospital San Rafael (fictional data) - practice database
-- Tables: doctores, pacientes, citas

DROP TABLE IF EXISTS citas;
DROP TABLE IF EXISTS pacientes;
DROP TABLE IF EXISTS doctores;

CREATE TABLE doctores (
  id INTEGER PRIMARY KEY,
  nombre VARCHAR(50),
  especialidad VARCHAR(30)
);

CREATE TABLE pacientes (
  id INTEGER PRIMARY KEY,
  nombre VARCHAR(50),
  edad INTEGER,
  ciudad VARCHAR(30)
);

CREATE TABLE citas (
  id INTEGER PRIMARY KEY,
  paciente_id INTEGER,
  doctor_id INTEGER,
  fecha DATE,
  estado VARCHAR(15),   -- 'completada', 'cancelada', 'no_show'
  costo DECIMAL(8,2),
  FOREIGN KEY (paciente_id) REFERENCES pacientes(id),
  FOREIGN KEY (doctor_id) REFERENCES doctores(id)
);

INSERT INTO doctores (id, nombre, especialidad) VALUES
(1, 'Dra. Laura Mendez', 'Cardiologia'),
(2, 'Dr. Jorge Ruiz', 'Cardiologia'),
(3, 'Dra. Sofia Torres', 'Pediatria'),
(4, 'Dr. Miguel Herrera', 'Medicina General'),
(5, 'Dra. Ana Castillo', 'Dermatologia'),
(6, 'Dr. Ricardo Lopez', 'Medicina General');

INSERT INTO pacientes (id, nombre, edad, ciudad) VALUES
(1, 'Carlos Ramirez', 45, 'Kelowna'),
(2, 'Maria Gonzalez', 32, 'West Kelowna'),
(3, 'Pedro Sanchez', 67, 'Kelowna'),
(4, 'Lucia Fernandez', 8, 'Vernon'),
(5, 'Diego Morales', 29, 'Kelowna'),
(6, 'Valeria Cruz', 54, 'Penticton'),
(7, 'Andres Vega', 5, 'West Kelowna'),
(8, 'Fernanda Rios', 38, 'Kelowna'),
(9, 'Roberto Diaz', 71, 'Vernon'),
(10, 'Camila Ortiz', 23, 'Kelowna'),
(11, 'Javier Navarro', 41, 'Penticton'),
(12, 'Isabel Romero', 60, 'West Kelowna');

INSERT INTO citas (id, paciente_id, doctor_id, fecha, estado, costo) VALUES
(1, 1, 1, '2026-11-02', 'completada', 250.00),
(2, 2, 4, '2026-11-03', 'completada', 80.00),
(3, 3, 1, '2026-11-04', 'completada', 250.00),
(4, 4, 3, '2026-11-05', 'completada', 120.00),
(5, 5, 4, '2026-11-06', 'no_show', 80.00),
(6, 6, 5, '2026-11-09', 'completada', 150.00),
(7, 3, 2, '2026-11-10', 'cancelada', 230.00),
(8, 7, 3, '2026-11-11', 'completada', 120.00),
(9, 8, 6, '2026-11-12', 'completada', 75.00),
(10, 1, 1, '2026-11-16', 'no_show', 250.00),
(11, 9, 2, '2026-11-17', 'completada', 230.00),
(12, 2, 5, '2026-11-18', 'completada', 150.00),
(13, 10, 4, '2026-11-19', 'cancelada', 80.00),
(14, 6, 1, '2026-11-23', 'completada', 250.00),
(15, 4, 3, '2026-11-24', 'no_show', 120.00),
(16, 8, 6, '2026-11-25', 'completada', 75.00),
(17, 3, 1, '2026-11-30', 'completada', 250.00),
(18, 5, 6, '2026-12-01', 'completada', 75.00),
(19, 9, 2, '2026-12-02', 'no_show', 230.00),
(20, 1, 4, '2026-12-03', 'completada', 80.00),
(21, 7, 3, '2026-12-04', 'completada', 120.00),
(22, 6, 5, '2026-12-04', 'cancelada', 150.00),
(23, 2, 4, '2026-12-05', 'completada', 80.00),
(24, 3, 1, '2026-12-07', 'completada', 250.00);
