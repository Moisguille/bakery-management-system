-- Cosulta para comprobar el cliente con mas pedidos y el numero de pedidos que ha hecho:
SELECT c.nombre AS Cliente, COUNT(p.id) AS NumeroDePedidos
FROM clientes c
JOIN pedidos p ON p.clienteId = c.id
GROUP BY c.id
ORDER BY NumeroDePedidos DESC
LIMIT 1;


-- Consulta para saber el producto mas vendido y cuantas unidades se han vedido de dicho producto:
SELECT p.nombre AS Producto, SUM(lp.unidades) AS UnidadesVendidas
FROM productos p
JOIN lineaspedido lp ON p.id = lp.productoId
GROUP BY p.id
ORDER BY UnidadesVendidas DESC
LIMIT 1;


-- Consulta para todos los productos disponibles a la venta:
SELECT productos.* FROM productos
WHERE productos.puedeVenderse = True;


-- Consulta de los productos vendidos:
SELECT productos.* FROM productos
JOIN lineaspedido ON lineaspedido.productoId = productos.id;


-- Detalles de un pedido dado:
-- Ejemplo de detalles del pedido 1
SELECT pedidos.* FROM pedidos WHERE pedidos.id = 1;


-- Detalles de los pedidos realizados por un clientes dado:
-- Ejemplo detalles de los pedidos del cliente 1
SELECT pedidos.* FROM pedidos WHERE  pedidos.clienteId = 1;


-- Consultar los pedidos en una fecha dada:
-- Ejemplo de los pedidos hechos ayer:
SELECT pedidos.* FROM pedidos WHERE DATE(pedidos.fechaRealizacion) = DATE_SUB(CURDATE(), INTERVAL 1 DAY);


-- Consultar los pedidos cancelados por cliente:
SELECT clientes.nombre AS Cliente, GROUP_CONCAT(pedidos.id SEPARATOR " ; ") AS PedidoId 
FROM clientes
JOIN pedidos ON pedidos.clienteId = clientes.id AND pedidos.estado = "Cancelado"
GROUP BY Cliente;


-- Cosultar  historial de ventas:
SELECT P.id AS PedidoID, C.nombre AS Cliente, P.fechaRealizacion AS FechaRealizacion, P.fechaEntrega AS FechaEntrega,
P.estado AS Estado, P.direccion AS Direccion, P.precioTotal AS PrecioTotal, GROUP_CONCAT(pr.nombre SEPARATOR ' / ') AS Productos,
GROUP_CONCAT(LP.unidades SEPARATOR ' / ') AS Unidades, GROUP_CONCAT(LP.precioUnitario SEPARATOR' / ') AS PreciosUnitarios
FROM Pedidos P
JOIN Clientes C ON P.clienteId = C.id
LEFT JOIN LineasPedido LP ON P.id = LP.pedidoId
JOIN productos pr ON pr.id = LP.productoId
GROUP BY P.id, C.nombre, P.fechaRealizacion, P.fechaEntrega, P.estado, P.direccion, P.precioTotal;
