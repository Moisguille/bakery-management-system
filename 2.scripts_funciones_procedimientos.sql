DELIMITER //

CREATE OR REPLACE FUNCTION ingredienteMasUtilizado() RETURNS VARCHAR(255)
BEGIN 
	-- declaramos la variable  
	DECLARE ingredienteMasUtilizado VARCHAR(255);
	
	SELECT ingredientes.nombre INTO ingredienteMasUtilizado
	FROM ingredientes
	JOIN productosingredientes ON ingredientes.id = productosingredientes.ingredienteId
	GROUP BY ingredientes.nombre 
	ORDER BY COUNT(ingredientes.id) DESC 
	LIMIT 1;

	-- retornamos el nombre del ingredinte mas utilizado
	RETURN ingredienteMasUtilizado;

END // 

	
CREATE OR REPLACE FUNCTION repartidorConMasEntregasMesyAnyo(IN F_mes INT, IN F_anyo INT) RETURNS VARCHAR(255)
BEGIN
	
	-- Declaración de variable
	DECLARE nombreRepartidor VARCHAR(255);
	
	-- Verificación de parámetros
	IF (F_mes > 12 OR F_mes < 1) THEN 
	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error en parametro Mes, DEBE ESTAR ENTRE 1 Y 12';
	END IF;
	
	IF ((F_anyo > YEAR(CURDATE()) OR F_anyo < 2000) OR (MONTH(CURDATE()) < F_mes AND YEAR(CURDATE() = F_anyo))) THEN 
	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error, La compañia no ha realizado envíos en dicho período';
	END IF; 
	
	SELECT repartidores.nombre INTO nombreRepartidor
	FROM repartidores 
	JOIN pedidos ON pedidos.repartidorId = repartidores.id
	WHERE MONTH(pedidos.fechaEntrega) = F_mes 
	AND YEAR(pedidos.fechaEntrega) = F_anyo 
	AND pedidos.estado = 'Entregado'
	GROUP BY repartidores.nombre
	ORDER BY COUNT(pedidos.id) DESC
	LIMIT 1;
	
	-- Retornar el nombre del repartidor
	RETURN nombreRepartidor; -- Devuelve solo el nombre de un repartidor (Debido a que una funcion no debe devolver una tabla )

END //


CREATE OR REPLACE FUNCTION mediaDiasEntreRealizacionyEntrega() RETURNS DECIMAL(10,2)
BEGIN 
	
	DECLARE media DECIMAL(10,2);
	
	-- Calculamos la media de la diferencia de días entre las fechas de realización y entrega
	SELECT AVG(TIMESTAMPDIFF(DAY, p.fechaRealizacion, p.fechaEntrega)) INTO media
	FROM pedidos p;
	
	RETURN media ;

END //

	
CREATE OR REPLACE FUNCTION gananciasMesAnyo(IN mes INT, IN anyo INT) RETURNS DECIMAL(10,2)
BEGIN
	
	DECLARE Ganancias DECIMAL(10,2);
	
	-- Verificación de parámetros
	IF (mes > 12 OR mes < 1) THEN 
	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error en parametro Mes, DEBE ESTAR ENTRE 1 Y 12';
	END IF;
	
	IF (anyo > YEAR(CURDATE()) OR anyo < 2000 OR (MONTH(CURDATE()) < mes AND YEAR(CURDATE() = anyo))) THEN 
	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error, La compañia no ha realizado envíos en dicho período';
	END IF;
	
	SELECT SUM(pedidos.precioTotal) INTO Ganancias
	FROM pedidos
	WHERE YEAR(pedidos.fechaRealizacion) = anyo AND MONTH(pedidos.fechaRealizacion) = mes;
	
	RETURN Ganancias;

END //


CREATE OR REPLACE FUNCTION  estadoPedido( IN id INT) RETURNS VARCHAR(255)
BEGIN

	DECLARE existe INT;
	
	SELECT COUNT(*) INTO existe
	FROM pedidos WHERE pedidos.id = id;

	IF existe = 0 THEN 
	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No hay pedidos con ese id';
	END IF;

	RETURN (SELECT pedidos.estado FROM pedidos WHERE pedidos.id = id);

END //

	
	
CREATE OR REPLACE PROCEDURE crearCliente(IN c_email VARCHAR(255), IN c_nombre VARCHAR(255), IN c_telefono VARCHAR(32))
BEGIN 

	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se ha podido registrar el cliente.';
	END;
	
	START TRANSACTION;
	
		INSERT INTO clientes (email,nombre,telefono) VALUES(c_email,c_nombre,c_telefono);
	
	COMMIT;

END //



CREATE OR REPLACE PROCEDURE crearRepartidor(IN r_email VARCHAR(255), IN r_nombre VARCHAR(255), IN r_salario DECIMAL(10,2), IN r_horario TEXT)
BEGIN 

	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se ha podido registrar el repartidor.';
	END;
	
	START TRANSACTION;
	
		INSERT INTO repartidores (email,nombre,salario,horario) VALUES(r_email,r_nombre,r_salario,r_horario);
	
	COMMIT;

END //


CREATE OR REPLACE PROCEDURE crearProducto(IN P_nombre VARCHAR(255), IN P_precio DECIMAL(10,2), IN P_stock_inicial INT)
BEGIN

	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error al crear producto';
	END;

	START TRANSACTION;

		-- Manejo de valor NULL para stock inicial
		IF P_stock_inicial IS NULL THEN
		SET P_stock_inicial = 0;
		END IF;
		
		-- Inserta un nuevo registro en la tabla `productos`
		INSERT INTO productos (nombre, precio, cantidad) 
		VALUES (P_nombre, ROUND(P_precio, 2), P_stock_inicial);

	COMMIT;

END //	


CREATE OR REPLACE PROCEDURE crearIngrediente(IN I_nombre VARCHAR(255), IN I_precio DECIMAL(10,2), IN I_fechaCaducidad DATE, IN I_cantidad INT)
BEGIN 
	
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error detectado al ingresar ingrediente.';
	END;
	
	START TRANSACTION;
	
		IF I_cantidad IS NULL THEN 
		SET I_cantidad = 0;
		END IF;
		
		INSERT INTO ingredientes (nombre,precio,fechaCaducidad, cantidad) VALUES(I_nombre,ROUND(I_precio,2),I_fechaCaducidad, I_cantidad);
	
	COMMIT;

END // 


CREATE OR REPLACE PROCEDURE asignarIngredienteA(IN i_ingredienteId INT, IN i_productoId INT)
BEGIN
	
	DECLARE v_ProductoExiste INT;
	DECLARE v_IngredienteExiste INT;
	
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error al asignar ingrediente al producto.';
	END;
	
	START TRANSACTION;
	
		-- Verificar si producto existe
		SELECT COUNT(*) INTO v_ProductoExiste
		FROM Productos p
		WHERE p.id = i_productoId;
		
		IF v_ProductoExiste = 0 THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El producto no existe';
		ROLLBACK;
		END IF;
		
		-- Verificar si ingrediente existe
		SELECT COUNT(*) INTO v_IngredienteExiste
		FROM Ingredientes i
		WHERE i.id = i_ingredienteId;
		
		IF v_IngredienteExiste = 0 THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El ingrediente no existe';
		ROLLBACK;
		END IF;
		
		-- Añadir la relacion
		INSERT INTO ProductosIngredientes(ingredienteId, productoId) VALUES (i_ingredienteId, i_productoId);
		
	COMMIT;

END //

	
CREATE OR REPLACE PROCEDURE crearPedido(IN P_clienteId INT, IN P_direccion VARCHAR(255), IN P_fechaEntrega DATETIME)
BEGIN

	DECLARE v_fechaEntrega DATETIME;

	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error al crear el pedido';
	END;

	START TRANSACTION;

		-- Manejo de valor NULL para fecha de entrega
		IF P_fechaEntrega IS NULL THEN
		SET v_fechaEntrega = DATE_ADD(SYSDATE(), INTERVAL 7 DAY); -- Por defecto se da una fecha estimada de entrega 7 días despues.
		ELSE
		SET v_fechaEntrega = P_fechaEntrega;
		END IF;
		
		-- Inserta un nuevo registro en la tabla `pedidos`
		INSERT INTO pedidos (fechaRealizacion, fechaEntrega, clienteId, estado, direccion)
		VALUES (SYSDATE(), v_fechaEntrega, P_clienteId, 'Pendiente', P_direccion);

	COMMIT;

END //


CREATE OR REPLACE PROCEDURE crearLineaPedido(IN lp_pedidoId INT,IN lp_productoId INT, IN lp_unidades INT)
BEGIN 
	
	DECLARE existePedido INT;
	DECLARE existeProducto INT;
	
	
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se ha podido crear la lineaPedido.';
	END;
	
	START TRANSACTION;
		
		SELECT COUNT(pedidos.id) INTO existePedido 
		FROM pedidos 
		WHERE pedidos.id = lp_pedidoId;
		
		IF existePedido = 0 THEN
		SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT = "No existe el pedido.";
		END IF;
		
		SELECT COUNT(productos.id) INTO existeProducto
		FROM productos 
		WHERE productos.id = lp_productoId;
		
		IF existeProducto = 0 THEN
		SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT = "No existe el producto.";
		END IF;
		
		INSERT INTO lineaspedido (pedidoId, productoId, unidades) VALUES (  lp_pedidoId, lp_productoId, lp_unidades);

	COMMIT;

END //


CREATE OR REPLACE PROCEDURE modificarProducto(IN p_id INT, IN p_nombre VARCHAR(255), IN p_precio DECIMAL(10,2), IN p_cantidad INT)
BEGIN 
	
	DECLARE nombre_p VARCHAR(255); 
	DECLARE precio_p DECIMAL(10,2);
	DECLARE cantidad_p INT;
	DECLARE existe INT;
	
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se ha podido modificar el producto.';
	END;
	
	START TRANSACTION;
	
		SET existe = (SELECT COUNT(*) FROM productos WHERE productos.id = p_id);
		
		IF existe = 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No hay productos con ese id';
	   	END IF;
	    
		IF p_nombre IS NULL THEN SET nombre_p = (SELECT productos.nombre FROM productos WHERE productos.id = p_id);
		ELSE SET nombre_p = p_nombre;
		END If;
		
		IF p_precio IS NULL THEN SET precio_p = (SELECT productos.precio FROM productos WHERE productos.id = p_id);
		ELSE SET precio_p = ROUND(p_precio,2);
		END IF;
		
		IF p_cantidad IS NULL THEN SET cantidad_p = (SELECT productos.cantidad FROM productos WHERE productos.id = p_id);
		ELSE SET cantidad_p = p_cantidad;
		END IF;
		
		UPDATE productos SET nombre = nombre_p, precio= precio_p, cantidad= cantidad_p WHERE id = p_id;
		
	COMMIT;
	
END//


CREATE OR REPLACE PROCEDURE cambiarDisponibilidadProducto(IN P_productoId INT)
BEGIN 

	DECLARE existe INT;	
	
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error al cambiar la disponibilidad del producto.';
	END;
	
	START TRANSACTION;
		
		SELECT COUNT(productos.id) INTO existe
		FROM productos
		WHERE productos.id = P_productoId;
		
		IF existe=0 THEN
		SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT = "No existe el producto.";
		END IF;
		
		UPDATE productos 
		SET puedeVenderse = (NOT puedeVenderse)
		WHERE id = P_productoId;
	
	COMMIT;

END //
	
		
CREATE OR REPLACE PROCEDURE asignarRepartidorA(IN i_repartidorId INT, IN i_pedidoId INT)
BEGIN
	
	DECLARE v_repartidor_existe INT;
	DECLARE v_pedido_existe INT;
	DECLARE estado_p VARCHAR(255);
	
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error al asignarle un pedido al repartidor';
	END;
	
	START TRANSACTION;
	
		-- Verificar si el repartidor existe
		SELECT COUNT(*) INTO v_repartidor_existe
		FROM Repartidores r
		WHERE r.id = i_repartidorId;
		
		IF v_repartidor_existe = 0 THEN
		ROLLBACK;
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El repartidor no existe';
		END IF;
		
		-- Verificar si el pedido existe
		SELECT COUNT(*) INTO v_pedido_existe
		FROM Pedidos p
		WHERE p.id = i_pedidoId;
		
		IF v_pedido_existe = 0 THEN
		ROLLBACK;
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El pedido no existe';
		END IF;
		
		SELECT pedidos.estado INTO estado_p
		FROM pedidos
		WHERE pedidos.id = i_pedidoId;
		
		IF estado_p IN ("Cancelado", "Entregado") THEN
		ROLLBACK;
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Este pedido ya se encuentra finalizado.';
		END IF;
		
		-- Asginar repartidor
		UPDATE pedidos p SET p.repartidorId = i_repartidorId, p.estado = "En Reparto" WHERE p.id = i_pedidoId;
		
	COMMIT;

END //


CREATE OR REPLACE PROCEDURE anularPedido(IN pedido_id INT)
BEGIN
		
	DECLARE existe INT;
	DECLARE estado VARCHAR(255);
	
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
		BEGIN
			ROLLBACK;
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error al anular el pedido';
		END;
		
	START TRANSACTION;

		SELECT COUNT(pedidos.id) INTO existe
		FROM pedidos
		WHERE pedidos.id = pedido_id;
		
		IF existe=0 THEN
		SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT = "No existe el pedido.";
		END IF;
		
		SELECT pedidos.estado INTO estado
		FROM pedidos
		WHERE pedidos.id = pedido_id;
		
		IF estado="Cancelado" THEN
		SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT = "El pedido ya se encontraba cancelado.";
		END IF;
		
		IF estado="Entregado" THEN
		SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT = "El pedido ya se encontraba entregado.";
		END IF;
		
		UPDATE pedidos SET estado = "Cancelado" WHERE pedidos.id = pedido_id;
		
	COMMIT;

END //
	
	
CREATE OR REPLACE PROCEDURE cambiarEstadoDe(IN i_pedidoId INT, IN i_nuevoEstado VARCHAR(255))
BEGIN
	
	DECLARE v_pedidoExiste INT;
	DECLARE estadoActual VARCHAR(255);
	
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error al cambiar el estado de producto';
	END;
	
	START TRANSACTION;
	
		-- COMPROBAR QUE EXISTE PEDIDO
		SELECT COUNT(*) INTO v_pedidoExiste
		FROM Pedidos p
		WHERE p.id = i_pedidoId;
		
		IF v_pedidoExiste = 0 THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No existe ese pedido';
		ROLLBACK;
		END IF;

		-- Llmada a la funcion estadoPedido para conocer el estado del pedido.
		SELECT estadoPedido(i_pedidoId) INTO estadoActual;
		
		IF estadoActual IN ("Cancelado", "Entregado") THEN
		SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT = "El pedido ya se encuentra finalizado.";
		END IF;
		
		IF i_nuevoEstado = "Cancelado" THEN
		CALL anularPedido(i_pedidoId); -- Llamada al procedimiento anular pedido.
		ELSE
		UPDATE pedidos SET estado = i_nuevoEstado WHERE pedidos.id = i_pedidoId;
		END IF;
	
	COMMIT;

END // 

DELIMITER ;
