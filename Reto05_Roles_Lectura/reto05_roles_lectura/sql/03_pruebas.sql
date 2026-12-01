-- Ejecutar con la cuenta biblioteca_app
SELECT CURRENT_USER();
SELECT CURRENT_ROLE();
SHOW GRANTS;
SELECT * FROM biblioteca_lab.materiales;
-- Se espera que estas operaciones sean denegadas (ejecutar por separado):
INSERT INTO biblioteca_lab.materiales (nombre, categoria) VALUES ('Tablet', 'Informática');
UPDATE biblioteca_lab.materiales SET categoria='Prueba' WHERE id=1;
DELETE FROM biblioteca_lab.materiales WHERE id=1;
