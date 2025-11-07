-- INSERTS
USE CampusPizzaSebas;
INSERT INTO Categorias (nombre) VALUES
('Gaseosas'),
('Jugos'),
('Pizzas'),
('Hamburguesas'),
('Perros');

INSERT INTO Ingredientes (nombre,descripcion) VALUES
('Cebolla','picada'),
('Tomate','fruto entero'),
('Papa','ripio'),
('Papa','papa entera'),
('Masa','bolsa paquetes de kilo');
INSERT INTO TipoPedidos (nombre) VALUES
('Domicilio'),
('programado'),
('Comer en tineda');
INSERT INTO TipoPagos (nombre) VALUES
('Tarjeta Credito'),
('Tarjeta Debito'),
('Cheque'),
('Efectivo');
INSERT INTO Clientes(nombre,apellido,cedula,telefono,email,direccion) VALUES
('sebastian','mora','111111111','3111111111','sebastian@gmail.com','calle 1'),
('paula','viviescas','222222222','322222222','@gmail.com','calle 2'),
('pedro','gomez','333333333','3333333333','@gmail.com','calle 3');
INSERT INTO Pedidos(idTipo,idTipoPago,precio) VALUES
(1,1,1000),
(2,2,2000),
(3,3,3000);
INSERT INTO Productos(nombre,descripcion,precio,idCategoria) VALUES
('cocacola','personal',1000,1),
('fresa','jugo en agua',2000,2),
('sencilla','una carne',3000,3),
('ranchero','salsa tocineta',4000,4);

INSERT INTO Combos(precio,nombre) VALUES
(10000,'combo1'),
(20000,'combo2'),
(30000,'combo3'),
(40000,'combo4');

INSERT INTO Productos_Combos(idProducto,idCombo) VALUES
(1,1),
(2,1),
(2,2),
(3,2);
INSERT INTO Adiciones(precio,nombre)VALUES
(1000,'tartara'),
(2000,'tocineta'),
(3000,'tomate'),
(4000,'queso');
INSERT INTO Pedidos_Adiciones(idPedido,idAdicion) VALUES
(1,1),
(2,1);
INSERT INTO Pedidos_Combos(idPedido,idCombo) VALUES
(2,1);
INSERT INTO Ingredientes_Adiciones(idIngrediente,idAdicion) VALUES
(2,1);

