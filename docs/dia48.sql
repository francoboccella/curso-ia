-- DIA 48 - PostgreSQL, Supabase y n8n
-- AI Automation & Implementation Jr.

-- 1. CREACION DE TABLAS

CREATE TABLE clientes (
    id_cliente INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL
);

CREATE TABLE solicitudes (
    id_solicitud INTEGER PRIMARY KEY,
    id_cliente INTEGER NOT NULL,
    servicio TEXT NOT NULL,
    importe INTEGER NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- 2. SEGURIDAD RLS

ALTER TABLE clientes ENABLE ROW LEVEL SECURITY;
ALTER TABLE solicitudes ENABLE ROW LEVEL SECURITY;

-- 3. INSERCION DE CLIENTES

INSERT INTO clientes VALUES (1, 'Dayana');
INSERT INTO clientes VALUES (2, 'Franco');
INSERT INTO clientes VALUES (3, 'Luca');
INSERT INTO clientes VALUES (4, 'Ana');

-- 4. INSERCION DE SOLICITUDES

INSERT INTO solicitudes VALUES (101, 1, 'trenzas', 18000);
INSERT INTO solicitudes VALUES (102, 2, 'alisado', 25000);
INSERT INTO solicitudes VALUES (103, 1, 'baño de crema', 12000);
INSERT INTO solicitudes VALUES (104, 3, 'alisado', 25000);

-- 5. CONSULTAS BASICAS

SELECT * FROM clientes;
SELECT * FROM solicitudes;

-- 6. INNER JOIN

SELECT clientes.nombre, solicitudes.servicio, solicitudes.importe
FROM clientes
INNER JOIN solicitudes
ON clientes.id_cliente = solicitudes.id_cliente;

-- 7. LEFT JOIN EJECUTADO DESDE N8N

SELECT clientes.nombre, solicitudes.servicio, solicitudes.importe
FROM clientes
LEFT JOIN solicitudes
ON clientes.id_cliente = solicitudes.id_cliente;

-- 8. INSERCION DESDE N8N

INSERT INTO clientes (id_cliente, nombre)
VALUES (5, 'Martina');

-- 9. VERIFICACION FINAL

SELECT * FROM clientes;