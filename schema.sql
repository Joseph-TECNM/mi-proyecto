PRAGMA foreign_keys = ON;

CREATE TABLE materias (
    id INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    profesor TEXT
);

CREATE TABLE tareas (
   id INTEGER PRIMARY KEY,
   titulo TEXT NOT NULL,
   fecha_entrega TEXT,
   estatus TEXT DEFAULT 'pendiente',
   materia_id INTEGER NOT NULL,
   FOREIGN KEY (materia_id) REFERENCES materias (id)
);

INSERT INTO materias (nombre) VALUES ('Graficación');
INSERT INTO materias (nombre) VALUES ('POO');
INSERT INTO materias (nombre) VALUES ('Cultura Empresarial');

INSERT INTO tareas (titulo, fecha_entrega, materia_id)
VALUES ('Proyecto 3D', '2026-12-15', 1);

INSERT INTO tareas (titulo, fecha_entrega, materia_id)
VALUES ('Practica Herencia', '2026-12-10', 2);

SELECT * FROM tareas;

