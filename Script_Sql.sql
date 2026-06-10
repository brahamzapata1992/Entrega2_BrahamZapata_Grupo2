CREATE DATABASE recursos_humanos;
USE recursos_humanos;

CREATE TABLE paises (
    pais_id INT NOT NULL,
    pais_nombre VARCHAR(50) NOT NULL,
    PRIMARY KEY (pais_id)
);

CREATE TABLE ciudades (
    ciud_id INT NOT NULL,
    ciud_pais_id INT NOT NULL,
    ciud_nombre VARCHAR(50) NOT NULL,
    PRIMARY KEY (ciud_id),
    FOREIGN KEY (ciud_pais_id) REFERENCES paises(pais_id)
);

CREATE TABLE localizaciones (
    localiz_id INT NOT NULL,
    localiz_ciudad_id INT NOT NULL,
    localiz_direccion VARCHAR(100) NOT NULL,
    PRIMARY KEY (localiz_id),
    FOREIGN KEY (localiz_ciudad_id) REFERENCES ciudades(ciud_id)
);

CREATE TABLE departamentos (
    dpto_id INT NOT NULL,
    dpto_nombre VARCHAR(50) NOT NULL,
    localiz_id INT NOT NULL,
    PRIMARY KEY (dpto_id),
    FOREIGN KEY (localiz_id) REFERENCES localizaciones(localiz_id)
);

CREATE TABLE cargos (
    cargo_id INT NOT NULL,
    cargo_nombre VARCHAR(50) NOT NULL,
    cargo_sueldo_minimo DECIMAL(10,2),
    cargo_sueldo_maximo DECIMAL(10,2),
    PRIMARY KEY (cargo_id)
);

CREATE TABLE empleados (
    empl_id INT NOT NULL,
    empl_primer_nombre VARCHAR(50) NOT NULL,
    empl_segundo_nombre VARCHAR(50),
    empl_email VARCHAR(100),
    empl_fecha_nac DATE,
    empl_sueldo DECIMAL(10,2),
    empl_comision DECIMAL(5,2),
    empl_cargo_id INT,
    empl_gerente_id INT,
    empl_dpto_id INT,
    PRIMARY KEY (empl_id),
    FOREIGN KEY (empl_cargo_id) REFERENCES cargos(cargo_id),
    FOREIGN KEY (empl_gerente_id) REFERENCES empleados(empl_id),
    FOREIGN KEY (empl_dpto_id) REFERENCES departamentos(dpto_id)
);

CREATE TABLE historico (
    emphist_id INT NOT NULL,
    emphist_fecha_retiro DATE,
    emphist_cargo_id INT,
    emphist_dpto_id INT,
    PRIMARY KEY (emphist_id),
    FOREIGN KEY (emphist_cargo_id) REFERENCES cargos(cargo_id),
    FOREIGN KEY (emphist_dpto_id) REFERENCES departamentos(dpto_id)
);

INSERT INTO paises VALUES (1, 'Colombia');
INSERT INTO paises VALUES (2, 'México');
INSERT INTO paises VALUES (3, 'Argentina');
INSERT INTO paises VALUES (4, 'Chile');
INSERT INTO paises VALUES (5, 'Perú');

INSERT INTO ciudades VALUES (1, 1, 'Bogotá');
INSERT INTO ciudades VALUES (2, 2, 'Ciudad de México');
INSERT INTO ciudades VALUES (3, 3, 'Buenos Aires');
INSERT INTO ciudades VALUES (4, 4, 'Santiago');
INSERT INTO ciudades VALUES (5, 5, 'Lima');

INSERT INTO localizaciones VALUES (1, 1, 'Calle 26 # 45-20');
INSERT INTO localizaciones VALUES (2, 2, 'Av. Reforma # 100');
INSERT INTO localizaciones VALUES (3, 3, 'Av. Corrientes # 350');
INSERT INTO localizaciones VALUES (4, 4, 'Av. Providencia # 1200');
INSERT INTO localizaciones VALUES (5, 5, 'Av. Arequipa # 800');

INSERT INTO departamentos VALUES (1, 'Recursos Humanos', 1);
INSERT INTO departamentos VALUES (2, 'Contabilidad', 2);
INSERT INTO departamentos VALUES (3, 'Tecnología', 3);
INSERT INTO departamentos VALUES (4, 'Ventas', 4);
INSERT INTO departamentos VALUES (5, 'Administración', 5);

INSERT INTO cargos VALUES (1, 'Gerente General', 4000000, 8000000);
INSERT INTO cargos VALUES (2, 'Analista de Recursos Humanos', 2500000, 4500000);
INSERT INTO cargos VALUES (3, 'Contador', 2800000, 5000000);
INSERT INTO cargos VALUES (4, 'Desarrollador', 3000000, 6000000);
INSERT INTO cargos VALUES (5, 'Asesor Comercial', 1800000, 3500000);

INSERT INTO empleados VALUES (1, 'Carlos', 'Andrés', 'carlos.andres@empresa.com', '1985-03-12', 7500000, 0.00, 1, NULL, 1);
INSERT INTO empleados VALUES (2, 'Laura', 'Marcela', 'laura.marcela@empresa.com', '1990-07-25', 3800000, 0.05, 2, 1, 1);
INSERT INTO empleados VALUES (3, 'Juan', 'David', 'juan.david@empresa.com', '1988-11-10', 4200000, 0.03, 3, 1, 2);
INSERT INTO empleados VALUES (4, 'Sofía', 'Valentina', 'sofia.valentina@empresa.com', '1995-01-18', 5200000, 0.04, 4, 1, 3);
INSERT INTO empleados VALUES (5, 'Andrés', 'Felipe', 'andres.felipe@empresa.com', '1992-09-05', 3000000, 0.06, 5, 1, 4);

INSERT INTO historico VALUES (1, '2024-01-15', 2, 1);
INSERT INTO historico VALUES (2, '2024-02-20', 3, 2);
INSERT INTO historico VALUES (3, '2024-03-10', 4, 3);
INSERT INTO historico VALUES (4, '2024-04-05', 5, 4);
INSERT INTO historico VALUES (5, '2024-05-12', 1, 5);

SELECT * FROM paises;
SELECT * FROM ciudades;
SELECT * FROM localizaciones;
SELECT * FROM departamentos;
SELECT * FROM cargos;
SELECT * FROM empleados;
SELECT * FROM historico;