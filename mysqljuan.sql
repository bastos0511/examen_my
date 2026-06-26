--1.el concepto de atomicidad hace referencia a que es algo pequeño e independiente.--





CREATE DATABASE hoja_servicios;
USE hoja_servicios;

CREATE TABLE tipo_servicio(
id INT AUTO_INCREMENT PRIMARY KEY,
id_ticket INT ,
clase_servicio ENUM('hardware', 'software') DEFAULT NULL
);

CREATE TABLE cliente(
id int AUTO_INCREMENT PRIMARY KEY,
cliente_nombre VARCHAR(100),
cliente_cedula VARCHAR(100),
cliente_telefono VARCHAR(100),
fecha_ingreso DATE
);

CREATE TABLE tecnico(
id INT AUTO_INCREMENT PRIMARY KEY,
id_tecnico INT,
nombre_tecnico VARCHAR(100),
especialidad_tecnico ENUM('hardware','software') DEFAULT NULL
);

CREATE TABLE materiales(
id INT AUTO_INCREMENT PRIMARY KEY,
lista_repuestos VARCHAR(100)
);

CREATE TABLE servicio(
id INT AUTO_INCREMENT PRIMARY KEY,
costo_total DECIMAL(10,2),
FOREIGN KEY (id) REFERENCES cliente(id),
FOREIGN KEY (id) REFERENCES tipo_servicio(id),
FOREIGN KEY (id) REFERENCES cliente(id),
FOREIGN KEY (id) REFERENCES tecnico(id),
FOREIGN KEY (id) REFERENCES tipo_servicio(id)
);