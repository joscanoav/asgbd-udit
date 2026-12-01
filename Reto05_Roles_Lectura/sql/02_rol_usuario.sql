-- Sustituye IP_CLIENTE por el host/IP real del laboratorio.
CREATE ROLE 'rol_biblioteca_lectura';
GRANT SELECT ON biblioteca_lab.materiales TO 'rol_biblioteca_lectura';
CREATE USER 'biblioteca_app'@'IP_CLIENTE' IDENTIFIED BY 'CAMBIA_ESTA_CLAVE';
GRANT 'rol_biblioteca_lectura' TO 'biblioteca_app'@'IP_CLIENTE';
SET DEFAULT ROLE 'rol_biblioteca_lectura' TO 'biblioteca_app'@'IP_CLIENTE';
SHOW GRANTS FOR 'rol_biblioteca_lectura';
SHOW GRANTS FOR 'biblioteca_app'@'IP_CLIENTE';
