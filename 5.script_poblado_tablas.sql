SET FOREIGN_KEY_CHECKS=0;
TRUNCATE TABLE Clientes;
TRUNCATE TABLE Repartidores;
TRUNCATE TABLE Productos;
TRUNCATE TABLE Ingredientes;
TRUNCATE TABLE ProductosIngredientes;
TRUNCATE TABLE Pedidos;
TRUNCATE TABLE LineasPedido;
SET FOREIGN_KEY_CHECKS=1;


INSERT INTO Clientes (id, email, nombre, telefono) VALUES 
(1,'correofernand@gmail.com', 'Fernando Román',' 635-86-34-25'),
(2,'Marito_casas@hotmail.com', 'Mario Casas',' +34 615-46-74-91'),
(3,'cferndagui@outlook.com', 'Carlos Fernando Aguilar',' 635-86-34-25'),
(4,'ana.martinez89@gmail.com', 'Ana Martínez', '629-45-78-32'),
(5,'luis.lopez23@yahoo.com', 'Luis López', '+34 612-34-56-78'),
(6,'sandra_garcia@outlook.com', 'Sandra García', '631-89-42-17');


INSERT INTO Repartidores (id, email, nombre, salario, horario) VALUES
(1,"JFernandez@gmail.com", "Juan Fernadez", 1250.00, "7:00-15:00 L-V"),
(2,"mario_gomez@gmail.com", "Mario Gomez", 1500.00, "7:00-15:00 L-S"),
(3,"aguilarPablo@gmail.com", "Pablo Aguilar", 1750.00, "7:00-15:00 L-D");


INSERT INTO Productos (id, nombre, precio, cantidad) VALUES
(1,"Mollete", 0.85, 50),
(2,"Baguette", 0.50, 50),
(3,"Pan cortado", 0.50, 50),
(4,"Viena", 0.90, 50),
(5,"Molde", 0.95, 50);


INSERT INTO Ingredientes (id, nombre, precio, fechaCaducidad, cantidad) VALUES
(1,"Harina", 1.00, '2030-11-01', 1000),
(2,"Sal", 0.01, "2028-12-011", 500),
(3,"Levadura", 0.50, "2029-12-011", 50);


INSERT INTO ProductosIngredientes (id, productoId, ingredienteId) VALUES
(1,1,1),
(2,1,2), 
(3,1,3),
(4,2,1),
(5,2,2),
(6,2,3),
(7,3,1), 
(8,3,2), 
(9,3,3), 
(10,4,1), 
(11,4,2), 
(12,4,3), 
(13,5,1), 
(14,5,2);


INSERT INTO Pedidos (id, fechaRealizacion, fechaEntrega, direccion, estado, clienteId, repartidorId) VALUES 
(1,DATE_SUB(SYSDATE(), INTERVAL 1 DAY), DATE_ADD(SYSDATE(), INTERVAL 1 DAY), 'Calle Feria 23, Sevilla','Pendiente', 1, NULL),
(2,DATE_SUB(SYSDATE(), INTERVAL 1 DAY), DATE_ADD(SYSDATE(), INTERVAL 1 DAY), 'Avenida de la Constitución 15, Sevilla', 'Pendiente', 1, NULL),
(3,SYSDATE(), DATE_ADD(SYSDATE(), INTERVAL 2 DAY), 'Calle Sierpes 8, Sevilla', 'Pendiente', 2, NULL),
(4,SYSDATE(), DATE_ADD(SYSDATE(), INTERVAL 3 DAY), 'Calle Betis 44, Sevilla', 'Pendiente', 2, NULL),
(5,SYSDATE(), DATE_ADD(SYSDATE(), INTERVAL 4 DAY), 'Calle San Jacinto 12, Sevilla', 'En Preparacion', 3, NULL),
(6,SYSDATE(), DATE_ADD(SYSDATE(), INTERVAL 5 DAY), 'Plaza de la Encarnación 10, Sevilla', 'En Preparacion', 3, NULL),
(7,SYSDATE(), DATE_ADD(SYSDATE(), INTERVAL 6 DAY), 'Calle Alfalfa 17, Sevilla', 'En Preparacion', 4, NULL),
(8,DATE_SUB(SYSDATE(), INTERVAL 32 DAY), DATE_SUB(SYSDATE(), INTERVAL 30 DAY), 'Calle Alfonso XII 19, Sevilla', 'Entregado', 4, 1),
(9,DATE_SUB(SYSDATE(), INTERVAL 33 DAY), DATE_SUB(SYSDATE(), INTERVAL 31 DAY), 'Calle Laraña 21, Sevilla', 'Entregado', 5, 2),
(10,DATE_SUB(SYSDATE(), INTERVAL 34 DAY), DATE_SUB(SYSDATE(), INTERVAL 32 DAY), 'Calle Cuna 30, Sevilla', 'Entregado', 6, 3);


INSERT INTO LineasPedido (id, pedidoId, productoId, unidades) VALUES 
(1,1,1,5),
(2,2,2,3),
(3,3,4,2),
(4,4,3,9),
(5,5,2,10),
(6,6,3,4),
(7,7,2,3),
(8,8,5,7),
(9,9,3,7),
(10,10,5,10);
