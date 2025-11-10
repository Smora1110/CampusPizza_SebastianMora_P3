CREATE DATABASE IF NOT EXISTS CampusPizzaSebas
    DEFAULT CHARACTER SET = 'utf8mb4';

USE CampusPizzaSebas;

CREATE TABLE IF NOT EXISTS Categorias(
    idCategoria INT AUTO_INCREMENT,
    nombre VARCHAR(50),
    PRIMARY KEY (idCategoria)
);
CREATE TABLE IF NOT EXISTS Ingredientes(
    idIngredientes INT AUTO_INCREMENT,
    nombre VARCHAR(50),
    descripcion VARCHAR(50),
    PRIMARY KEY (idIngredientes)
);
CREATE TABLE IF NOT EXISTS TipoPedidos(
    idTipo INT AUTO_INCREMENT,
    nombre VARCHAR(50),
    PRIMARY KEY (idTipo)
);
CREATE TABLE IF NOT EXISTS TipoPagos(
    idTipoPago INT AUTO_INCREMENT,
    nombre VARCHAR(50),
    PRIMARY KEY (idTipoPago)
);
CREATE TABLE IF NOT EXISTS Clientes(
    idCliente INT AUTO_INCREMENT,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    cedula VARCHAR(50) UNIQUE,
    telefono VARCHAR(50),
    email VARCHAR(50),
    direccion VARCHAR(50),
    PRIMARY KEY (idCliente)
);

CREATE TABLE IF NOT EXISTS Pedidos(
    idPedido INT AUTO_INCREMENT,
    idTipo INT,
    idTipoPago INT,
    idCliente INT,
    precio INT(12),
    PRIMARY KEY (idPedido),
    Foreign Key (idTipo) REFERENCES TipoPedidos(idTipo),
    Foreign Key (idTipoPago) REFERENCES TipoPagos(idTipoPago),
    Foreign Key (idCliente) REFERENCES Clientes(idCliente)
);

CREATE TABLE IF NOT EXISTS Productos(
    idProducto INT AUTO_INCREMENT,
    nombre VARCHAR(50),
    descripcion VARCHAR(50),
    precio INT(12),
    idCategoria INT,
    PRIMARY KEY (idProducto),
    Foreign Key (idCategoria) REFERENCES Categorias(idCategoria)
);
CREATE TABLE IF NOT EXISTS Combos(
    idCombo INT AUTO_INCREMENT,
    precio INT (12),
    nombre VARCHAR(50),
    PRIMARY KEY (idCombo)
);
CREATE TABLE IF NOT EXISTS Productos_Combos(
    idProducto INT ,
    idCombo INT,
    PRIMARY KEY (idProducto,idCombo),
    FOREIGN KEY (idProducto) REFERENCES Productos(idProducto),
    FOREIGN KEY (idCombo) REFERENCES Combos(idCombo)
);
CREATE TABLE IF NOT EXISTS Adiciones(
    idAdicion INT AUTO_INCREMENT,
    precio INT (12),
    nombre VARCHAR(50),
    PRIMARY KEY (idAdicion)
);
CREATE TABLE IF NOT EXISTS Pedidos_Adiciones(
    idPedido INT ,
    idAdicion INT,
    PRIMARY KEY (idPedido,idAdicion),
    FOREIGN KEY (idPedido) REFERENCES Pedidos(idPedido),
    FOREIGN KEY (idAdicion) REFERENCES Adiciones(idAdicion)
);
CREATE TABLE IF NOT EXISTS Pedidos_Combos(
    idPedido INT ,
    idCombo INT,
    PRIMARY KEY (idPedido,idCombo),
    FOREIGN KEY (idPedido) REFERENCES Pedidos(idPedido),
    FOREIGN KEY (idCombo) REFERENCES Combos(idCombo)
);
CREATE TABLE IF NOT EXISTS Ingredientes_Adiciones(
    idIngrediente INT ,
    idAdicion INT,
    PRIMARY KEY (idIngrediente,idAdicion),
    FOREIGN KEY (idIngrediente) REFERENCES Ingredientes(idIngredientes),
    FOREIGN KEY (idAdicion) REFERENCES Adiciones(idAdicion)
);
CREATE TABLE IF NOT EXISTS Pedidos_Productos(
    idPedido INT ,
    idProducto INT,
    PRIMARY KEY (idPedido,idProducto),
    FOREIGN KEY (idPedido) REFERENCES Pedidos(idPedido),
    FOREIGN KEY (idProducto) REFERENCES Productos(idProducto)
);
CREATE TABLE IF NOT EXISTS Menu(
    idMenu INT AUTO_INCREMENT,
    idProducto INT,
    idAdicion INT,
    idCombo INT,
    PRIMARY KEY (idMenu),
    Foreign Key (idProducto) REFERENCES Productos(idProducto),
    Foreign Key (idAdicion) REFERENCES Adiciones(idAdicion),
    Foreign Key (idCombo) REFERENCES Combos(idCombo)
);