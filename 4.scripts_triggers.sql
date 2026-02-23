DELIMITER //

CREATE OR REPLACE TRIGGER anulacionRestringida BEFORE UPDATE ON pedidos FOR EACH ROW
BEGIN

	DECLARE fEntrega DATETIME;
	DECLARE estado VARCHAR(255);
	DECLARE fActual DATETIME;
	
	-- Asgino fecha de entrega, fecha actual y estado al que va a pasar el pedido.
	SET fEntrega = OLD.fechaEntrega;
	
	SET fActual = SYSDATE();
	
	SET estado = NEW.estado;
	
	-- Si el pedido pasa al estado "Cancelado" y la diferencia de horas entre la fecha de entrega y la actual es menor a 24 salta el mensaje de error y se evita la cancelacion del pedido.
	IF (estado = "Cancelado" AND (TIMESTAMPDIFF(HOUR, fActual, fEntrega) < 24) ) THEN
	SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT = "No se puede cancelar el pedido ya que se encuentra a menos de 24 horas de su fecha de entrega";
	END IF;

END//


CREATE OR REPLACE TRIGGER peticionRestringida BEFORE INSERT ON pedidos FOR EACH ROW
BEGIN
	
	DECLARE fEntrega DATETIME;
	DECLARE fActual DATETIME;
	DECLARE mError TEXT;
	DECLARE direccion VARCHAR(255);
	
	-- Asgino fecha de entrega y fecha actual.
	SET fEntrega = NEW.fechaEntrega;
	
	SET fActual = NEW.fechaRealizacion;
	
	-- Si se intenta seleccionasr una fehca de entrega anterior a la de hoy salta error.
	IF TIMESTAMPDIFF(HOUR, fActual, fEntrega) < 0 THEN
	SET mError =  "No se puede realizar el pedido ya que se ha seleccionado una fecha de entrega anterior a la actual.";
	SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT = mError;
	END IF;
	
	-- Si la diferencia de horas entre la fecha de entrega y la actual es menor a 36 salta el mensaje de error y se evita la creacion del pedido al no tener suficiente margen de tiempo.
	IF TIMESTAMPDIFF(HOUR, fActual, fEntrega) < 36 THEN
	SET mError =  "No se puede realizar el pedido ya que necesitas al menos 36 horas de antelacion respecto de la fecha de entrega seleccionada";
	SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT = mError;
	END IF;
	
	-- Asgino la direccion del nuevo pedido
	SET direccion = NEW.direccion;
	
	-- Si la direccion no pertenece a Sevilla se evitara que se haga el pedido y se informara del erorr.
	IF (direccion NOT LIKE "%Sevilla%") THEN
	SET mError = "Solo se pueden solicitar pedidos a una direccion perteneciente a Sevilla.";
	SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT = mError;
	END IF;

END//


CREATE OR REPLACE TRIGGER unidadesMaximas BEFORE INSERT ON lineaspedido FOR EACH ROW
BEGIN

	DECLARE unidadesLP INT;
	DECLARE unidadesP INT;
	DECLARE nuevoPedido INT;
	
	-- Asgino id del pedido y unidades de la linea de pedido.
	SET nuevoPedido = NEW.pedidoId;
	
	SET unidadesLP = NEW.unidades;
	
	-- Asgino las unidades totales que tiene el pedido actualmente.
	SELECT SUM(lp.unidades) INTO unidadesP
	FROM pedidos p
	JOIN lineaspedido lp ON p.id = lp.pedidoId
	WHERE p.id=nuevoPedido;
	
	-- Si al sumar las unidades de la linea del pedido a las totales del pedido excede el limite de 100 salta el mensaje de error informando de que no se puede pasar de 100 unidades por pedido.
	IF (unidadesLP + unidadesP > 100) THEN
	SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT = "Ha alcanzado el limite de 100 unidades por pedido.";
	END IF;

END//
	

CREATE OR REPLACE TRIGGER disminucionDeUnidades BEFORE INSERT ON lineaspedido FOR EACH ROW
BEGIN
	
	UPDATE productos SET cantidad = cantidad - NEW.unidades WHERE NEW.productoId = productos.id;

END //


CREATE OR REPLACE TRIGGER disponibilidad BEFORE INSERT ON lineaspedido FOR EACH ROW
BEGIN
	
	DECLARE disponibilidad BOOLEAN;
	
	SELECT productos.puedeVenderse INTO disponibilidad
	FROM productos
	WHERE productos.id = NEW.productoId;
	
	IF disponibilidad = FALSE THEN
	SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT = "El producto no está a la venta.";
	END IF;
	
END //

	
CREATE OR REPLACE TRIGGER actualizarPrecio BEFORE INSERT ON LineasPedido FOR EACH ROW
BEGIN
	
	DECLARE v_precio DECIMAL(10,2);
	DECLARE v_precioTotal DECIMAL(10,2);
	
	-- Obtener precio
	SELECT productos.precio INTO v_precio
	FROM productos 
	WHERE productos.id = NEW.productoId;
	
	-- Asignar precio unitario a la nueva linea con el precio de su producto.
	SET new.precioUnitario = v_precio;
	
	-- Precio total actual del pedido de la linea
	SELECT p.precioTotal INTO v_precioTotal
	FROM pedidos p
	WHERE new.pedidoId = p.id;
	
	-- Actualizar el precio total del pedido resultante de añadir la linea
	UPDATE Pedidos SET precioTotal= v_precioTotal + (NEW.precioUnitario * NEW.unidades) WHERE Pedidos.id = new.pedidoId;

END //

CREATE OR REPLACE TRIGGER fechaCaducidadRestringida BEFORE insert ON Ingredientes FOR EACH ROW 
BEGIN
	DECLARE fechaCaducidadN DATE ;
	
	SET fechaCaducidadN = NEW.fechaCaducidad;
	
	 IF fechaCaducidadN< CURDATE() THEN 
	 SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = "la fecha de caducidad no puede ser anterior a la del dia actual";
	 END IF;
 END // 
 

DELIMITER ;
