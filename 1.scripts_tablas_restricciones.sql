DROP TABLE IF EXISTS LineasPedido;
DROP TABLE IF EXISTS Pedidos;
DROP TABLE IF EXISTS ProductosIngredientes;
DROP TABLE IF EXISTS Ingredientes;
DROP TABLE IF EXISTS Productos;
DROP TABLE IF EXISTS Repartidores;
DROP TABLE IF EXISTS Clientes;


CREATE OR REPLACE TABLE Clientes(
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) NOT NULL,
    nombre VARCHAR(255) NOT NULL,
    telefono VARCHAR(32) NOT NULL,
    CONSTRAINT emailUnico UNIQUE(email)
);


CREATE OR REPLACE TABLE Repartidores(
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) NOT NULL,
    nombre VARCHAR(25) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    horario VARCHAR(255) NOT NULL,
    CONSTRAINT emailUnico UNIQUE(email),
    CONSTRAINT salarioNegativo CHECK (salario >=0.00)
);


CREATE OR REPLACE TABLE Productos(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    cantidad INT NOT NULL,
    puedeVenderse BOOLEAN DEFAULT True,
    CONSTRAINT nombreUnico UNIQUE(nombre),
    CONSTRAINT precioNegativo CHECK (precio >=0.00),
    CONSTRAINT cantidadNegativa CHECK (cantidad >=0)
);


CREATE OR REPLACE TABLE Ingredientes(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    fechaCaducidad DATE NOT NULL,
    cantidad INT NOT NULL,
    CONSTRAINT nombreUnico UNIQUE(nombre),
    CONSTRAINT precioNegativo CHECK (precio >=0.00),
    CONSTRAINT cantidadNegativa CHECK (cantidad >=0)
);


CREATE OR REPLACE TABLE ProductosIngredientes(
    id INT PRIMARY KEY AUTO_INCREMENT,
    ingredienteId INT NOT NULL,
    productoId INT NOT NULL,
    FOREIGN KEY (ingredienteId) REFERENCES Ingredientes(id),
    FOREIGN KEY (productoId) REFERENCES Productos(id),
    CONSTRAINT relacionUnica UNIQUE(ingredienteId, productoId)
);


CREATE OR REPLACE TABLE Pedidos(
    id INT PRIMARY KEY AUTO_INCREMENT,
    repartidorId INT,
    clienteId INT NOT NULL,
    fechaRealizacion DATETIME NOT NULL,
    fechaEntrega DATETIME NOT NULL,
    estado VARCHAR(16) NOT NULL,
    direccion VARCHAR(255) NOT NULL, 
    precioTotal DECIMAL(10,2) DEFAULT 0.00,
    FOREIGN KEY (repartidorId) REFERENCES Repartidores(id),
    FOREIGN KEY (clienteId) REFERENCES Clientes(id),
    CONSTRAINT estadosPredefinidos CHECK (estado IN ('Pendiente' , 'En Preparacion','En Reparto', 'Entregado', 'Cancelado')),
    CONSTRAINT precioNegativo CHECK (precioTotal>=0.00)
);


CREATE OR REPLACE TABLE LineasPedido(
    id INT PRIMARY KEY AUTO_INCREMENT,
    pedidoId INT NOT NULL,
    productoId INT NOT NULL,
    unidades INT NOT NULL,
    precioUnitario DECIMAL(10,2) DEFAULT 0.00,
    FOREIGN KEY (pedidoId) REFERENCES Pedidos(id),
    FOREIGN KEY (productoId) REFERENCES Productos(id),
    CONSTRAINT lineaUnica UNIQUE(pedidoId, productoId),
    CONSTRAINT unidadesMaximas CHECK (unidades > 0 AND unidades <=100),
    CONSTRAINT precioNegativo  CHECK (precioUnitario>=0.00)
);
