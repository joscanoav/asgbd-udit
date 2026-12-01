# Reto 5 · Roles y privilegios mínimos en MySQL
**0377 · ASGBD · 2.º ASIR**

## Objetivo
Practicar roles y privilegios mínimos en MySQL 8.4 mediante un laboratorio independiente. Crearás `biblioteca_lab`, un rol exclusivamente de lectura y una cuenta de servicio. **No modifiques `proyecto_udit`.**

## Entorno
- MySQL 8.4 en la VM utilizada en retos anteriores.
- DBeaver en el equipo físico.
- Cuenta administrativa de laboratorio con permisos para crear bases, roles, usuarios y asignar permisos.

## Escenario y organización
Una aplicación de ejemplo consulta el catálogo de materiales de una biblioteca de aula. El rol solo tendrá `SELECT`.

Añade a tu repositorio de equipo, respetando su estructura, los SQL, documentación y capturas. Estructura orientativa:
```text
db/reto05/01_biblioteca_lab.sql
db/reto05/02_rol_usuario.sql
db/reto05/03_pruebas.sql
docs/retos/reto05-asgbd.md
capturas/reto05/
```
Las imágenes de este README son ilustrativas, no evidencias reales. Tus capturas deben ser propias.

## 1. Preparar la base de laboratorio
Con DBeaver, conectado con tu cuenta administrativa:
```sql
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

SHOW TABLES;
SELECT * FROM materiales;
```
![Referencia ilustrativa: tabla](images/01_biblioteca.png)

## 2. Crear un rol de lectura
Un rol agrupa privilegios. Primero crea el rol y concede solo SELECT sobre la tabla:
```sql
CREATE ROLE 'rol_biblioteca_lectura';
GRANT SELECT ON biblioteca_lab.materiales
TO 'rol_biblioteca_lectura';

SHOW GRANTS FOR 'rol_biblioteca_lectura';
```
![Referencia ilustrativa: rol](images/02_rol.png)

## 3. Crear el usuario y asignar el rol
Utiliza el host/IP del cliente correspondiente a tu laboratorio, siguiendo la restricción aplicada en el Reto 4. No uses `%` sin justificarlo. Sustituye `IP_CLIENTE` por el host real; no ejecutes literalmente el marcador. No publiques contraseñas.
```sql
CREATE USER 'biblioteca_app'@'IP_CLIENTE'
IDENTIFIED BY 'CAMBIA_ESTA_CLAVE';

GRANT 'rol_biblioteca_lectura'
TO 'biblioteca_app'@'IP_CLIENTE';

SET DEFAULT ROLE 'rol_biblioteca_lectura'
TO 'biblioteca_app'@'IP_CLIENTE';

SHOW GRANTS FOR 'biblioteca_app'@'IP_CLIENTE';
```
![Referencia ilustrativa: usuario](images/03_usuario.png)

## 4. Conectar desde DBeaver y verificar
Crea una conexión nueva con `biblioteca_app` y la contraseña que configuraste. Utiliza el host/IP de tu laboratorio. No uses la conexión administrativa para estas pruebas.
```sql
SELECT CURRENT_USER();
SELECT CURRENT_ROLE();
SHOW GRANTS;
```
Comprueba que la cuenta y el rol activo son los esperados. Si el rol no está activo, revisa su asignación y configuración por defecto; no concedas privilegios adicionales como solución improvisada.

## 5. Probar los permisos
**Consulta permitida:**
```sql
SELECT * FROM biblioteca_lab.materiales;
```
**Ejecuta cada operación de escritura por separado; se espera que sea denegada:**
```sql
INSERT INTO biblioteca_lab.materiales (nombre, categoria)
VALUES ('Tablet', 'Informática');
```
```sql
UPDATE biblioteca_lab.materiales SET categoria='Prueba' WHERE id=1;
```
```sql
DELETE FROM biblioteca_lab.materiales WHERE id=1;
```
Si una escritura funciona, detente y revisa qué cuenta, conexión y privilegios estás utilizando.
![Referencia ilustrativa: pruebas](images/04_pruebas.png)

## 6. Documentación
Crea `docs/retos/reto05-asgbd.md` y documenta:
- Finalidad de la base y tabla.
- Rol y privilegio concedido.
- Usuario, host configurado y asignación del rol (sin contraseña).
- Resultados de `CURRENT_ROLE()` y `SHOW GRANTS`.
- SELECT que funciona y las tres operaciones denegadas.
- Incidencias y soluciones.

## Evidencias
Capturas propias de la tabla y datos; creación y grants del rol; usuario y asignación; conexión DBeaver; `CURRENT_ROLE()`; SELECT exitoso; INSERT, UPDATE y DELETE denegados. Guarda en `capturas/reto05/`.

## Entrega en GitHub
1. Trabaja en tu rama y vincula la issue.
2. Añade scripts, documentación y evidencias.
3. Realiza commits claros y abre PR hacia `main`.
4. Solicita revisión a un compañero y corrige observaciones.
5. Usa `Closes #N` en la PR cuando corresponda y sigue el flujo de integración del equipo.

## Checklist
- [ ] `biblioteca_lab` creada y tabla/datos preparados.
- [ ] Rol creado y con únicamente SELECT sobre la tabla.
- [ ] Usuario independiente creado con host restringido.
- [ ] Rol asignado y predeterminado.
- [ ] Conexión independiente verificada.
- [ ] `CURRENT_ROLE()` y `SHOW GRANTS` comprobados.
- [ ] SELECT funciona.
- [ ] INSERT, UPDATE y DELETE denegados.
- [ ] Documentación y capturas propias añadidas.
- [ ] PR abierta y revisada.

## Criterios de evaluación
| Criterio | Evidencia |
|---|---|
| Base de laboratorio | Tabla y datos comprobables |
| Rol y privilegios | Rol con solo SELECT |
| Cuenta | Usuario independiente y rol asignado |
| Verificación | Rol activo y grants comprobados |
| Pruebas | SELECT permitido y escritura denegada |
| Documentación | Explicación y capturas propias |
| GitHub | Issue, commits, PR y revisión |

## Conclusión
Has practicado cómo separar una cuenta de servicio de los privilegios que necesita, aplicando el mínimo privilegio mediante un rol. El laboratorio es independiente: el acceso a la base real del proyecto deberá revisarse con DAM y comprobarse en el entorno compartido.
