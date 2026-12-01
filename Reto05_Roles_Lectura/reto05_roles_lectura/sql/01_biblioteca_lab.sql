CREATE DATABASE biblioteca_lab;
USE biblioteca_lab;
CREATE TABLE materiales (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL
);
INSERT INTO materiales (nombre, categoria) VALUES
('Portátil de aula', 'Informática'),
('Cable HDMI', 'Accesorios'),
('Proyector', 'Audiovisual'),
('Ratón inalámbrico', 'Informática');
SELECT * FROM materiales;
