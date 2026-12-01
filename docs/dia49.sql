-- Día 49 - Migración de Google Sheets a PostgreSQL
-- Objetivo: implementar un proceso ETL idempotente.
-- Herramientas: Google Sheets, n8n, PostgreSQL y Supabase.

-- 1. Consulta parametrizada utilizada en n8n.
-- $1 recibe el id_cliente.
-- $2 recibe el nombre.
-- Ejecutar desde n8n con los parámetros correspondientes.

INSERT INTO clientes (id_cliente, nombre)
VALUES ($1, $2)
ON CONFLICT (id_cliente) DO NOTHING;

-- 2. Consultar todos los clientes.

SELECT * FROM clientes;

-- 3. Contar la cantidad total de clientes.

SELECT COUNT(*) FROM clientes;

-- 4. Ordenar los clientes por identificador.

SELECT * FROM clientes
ORDER BY id_cliente ASC;

-- 5. Verificar la existencia de identificadores duplicados.

SELECT id_cliente, COUNT(*)
FROM clientes
GROUP BY id_cliente
HAVING COUNT(*) > 1;

-- Resultados comprobados:
-- Estado inicial: 5 clientes.
-- Primera migración: 10 clientes.
-- Segunda ejecución: 10 clientes.
-- Desafío autónomo: 13 clientes.

-- Evaluación práctica: 10/10.
-- Evaluación teórica: 5/10.
-- Calificación diaria: 7.5/10.
-- Evaluación semanal: 9.33/10.