CREATE DATABASE LogisticaEntregas;
GO
USE LogisticaEntregas;
GO


-- CLIENTES
CREATE TABLE Clientes (
    ClienteID INT PRIMARY KEY IDENTITY,
    Nombre_Completo VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Telefono VARCHAR(20),
    Direccion VARCHAR(150),
    Tipo_Documento VARCHAR(20),
    Numero_Documento VARBINARY(MAX),
    Fecha_Registro DATE DEFAULT GETDATE()
);

-- REPARTIDORES
CREATE TABLE Repartidores (
    RepartidorID INT PRIMARY KEY IDENTITY,
    Nombre_Completo VARCHAR(100),
    Licencia_Conducir VARBINARY(MAX),
    Telefono VARCHAR(20),
    Usuario VARCHAR(50),
    Contrasena VARBINARY(MAX),
    Estado VARCHAR(20)
);

-- VEHICULOS
CREATE TABLE Vehiculos (
    VehiculoID INT PRIMARY KEY IDENTITY,
    Tipo VARCHAR(50),
    Placa VARCHAR(20),
    Capacidad DECIMAL(10,2),
    Estado VARCHAR(20)
);

-- PEDIDOS
CREATE TABLE Pedidos (
    PedidoID INT PRIMARY KEY IDENTITY,
    ClienteID INT,
    Fecha_Pedido DATETIME DEFAULT GETDATE(),
    Direccion_Entrega VARCHAR(150),
    Estado VARCHAR(20),
    Total DECIMAL(10,2),
    FOREIGN KEY (ClienteID) REFERENCES Clientes(ClienteID)
);

-- DETALLE
CREATE TABLE Detalle_Pedido (
    DetalleID INT PRIMARY KEY IDENTITY,
    PedidoID INT,
    Producto VARCHAR(100),
    Cantidad INT,
    Precio_Unitario DECIMAL(10,2),
    Subtotal DECIMAL(10,2),
    FOREIGN KEY (PedidoID) REFERENCES Pedidos(PedidoID)
);

-- ENTREGAS
CREATE TABLE Entregas (
    EntregaID INT PRIMARY KEY IDENTITY,
    PedidoID INT,
    RepartidorID INT,
    VehiculoID INT,
    Fecha_Salida DATETIME,
    Fecha_Entrega DATETIME,
    Estado VARCHAR(20),
    Evidencia_Entrega VARBINARY(MAX),
    FOREIGN KEY (PedidoID) REFERENCES Pedidos(PedidoID),
    FOREIGN KEY (RepartidorID) REFERENCES Repartidores(RepartidorID),
    FOREIGN KEY (VehiculoID) REFERENCES Vehiculos(VehiculoID)
);

-- PAGOS
CREATE TABLE Pagos (
    PagoID INT PRIMARY KEY IDENTITY,
    PedidoID INT,
    Fecha_Pago DATE,
    Metodo_Pago VARCHAR(30),
    Referencia_Pago VARBINARY(MAX),
    Monto DECIMAL(10,2),
    FOREIGN KEY (PedidoID) REFERENCES Pedidos(PedidoID)
);

-- ERRORES
-- TABLA DE ERRORES
CREATE TABLE Errores(
    ErrorID INT PRIMARY KEY IDENTITY,
    Mensaje NVARCHAR(4000),
    Procedimiento NVARCHAR(100),
    Fecha DATETIME DEFAULT GETDATE()
);

-- AUDITORIA
-- AUDITORIA CLIENTES
CREATE TABLE Clientes_Auditoria_Insert (
    AuditoriaID INT PRIMARY KEY IDENTITY,
    ClienteID INT,
    Nombre_Completo VARCHAR(100),
    Email VARCHAR(100),
    Telefono VARCHAR(20),
    Direccion VARCHAR(150),
    Tipo_Documento VARCHAR(20),
    Numero_Documento VARBINARY(MAX),
    Fecha_Registro DATE,
    Fecha_Auditoria DATETIME DEFAULT GETDATE()
);

CREATE TABLE Clientes_Auditoria_Delete (
    AuditoriaID INT PRIMARY KEY IDENTITY,
    ClienteID INT,
    Nombre_Completo VARCHAR(100),
    Email VARCHAR(100),
    Telefono VARCHAR(20),
    Direccion VARCHAR(150),
    Tipo_Documento VARCHAR(20),
    Numero_Documento VARBINARY(MAX),
    Fecha_Registro DATE,
    Fecha_Auditoria DATETIME DEFAULT GETDATE()
);

Create Table Clientes_Auditoria_Update(
    AuditoriaID INT PRIMARY KEY IDENTITY,
    ClienteID INT, 
    Nombre_Completo_Anterior NVarchar(100),
    Nombre_Completo_Nuevo NVarchar(100), 

    Email_Anterior NVarchar (100), 
    Email_Nuevo NVarchar (100), 

    Telefono_Anterior NVarchar (20), 
    Telefono_Nuevo NVarchar (20), 

    Direccion_Anterior NVarchar (150),
    Direccion_Nuevo NVarchar (150), 

    Tipo_Documento_Anterior NVARCHAR(20), 
    Tipo_Documento_Nuevo NVARCHAR(20), 

    Numero_Documento_Anterior VARBINARY(MAX), 
    Numero_Documento_Nuevo VARBINARY(MAX), 

    Fecha_Registro DATE,
    Fecha_Auditoria DATETIME DEFAULT GETDATE(), 
);

-- AUDITORIA REPARTIDORES
Create Table Repartidores_Auditoria_Insert(
    AuditoriaID INT PRIMARY KEY IDENTITY, 
    RepartidorID INT, 
    Nombre_Completo Varchar(100),
    Licencia_Conducir VARBINARY(MAX), 
    Telefono VARCHAR(20), 
    Usuario VARCHAR(50), 
    Contraseña VARBINARY(MAX), 
    Fecha_Auditoria DATETIME DEFAULT GETDATE()
);

Create Table Repartidores_Auditoria_Delete(
    AuditoriaID INT PRIMARY KEY IDENTITY, 
    RepartidorID INT, 
    Nombre_Completo Varchar(100), 
    Licencia_Conducir VARBINARY(MAX),
    Telefono VARCHAR(20), 
    Usuario VARCHAR(50), 
    Contraseña VARBINARY(MAX), 
    Fecha_Auditoria DATETIME DEFAULT GETDATE(), 
);

Create Table Repartidores_Auditoria_Update(
    AuditoriaID INT PRIMARY KEY IDENTITY,
    RepartidorID INT, 

    Nombre_Completo_Anterior Varchar(100), 
    Nombre_Completo_Nuevo Varchar(100), 

    Licencia_Conducir_Anterior VARBINARY(MAX),
    Licencia_Conducir_Nuevo VARBINARY(MAX), 

    Telefono_Anterior VARCHAR(20), 
    Telefono_Nuevo VARCHAR(20), 

    Usuario_Anterior VARCHAR(50), 
    Usuario_Nuevo VARCHAR(50), 

    Contraseña_Anterior VARBINARY(MAX), 
    Contraseña_Nuevo VARBINARY(MAX), 

    Fecha_Auditoria DATETIME DEFAULT GETDATE(),
);

-- AUDITORIA VEHICULOS
Create Table Vehiculos_Auditoria_Insert(
    AuditoriaID INT PRIMARY KEY IDENTITY, 
    VehiculoID INT,
    Tipo VARCHAR(50), 
    Placa VARCHAR(20), 
    Capacidad DECIMAL(10, 2), 
    Fecha_Auditoria DATETIME DEFAULT GETDATE(), 
);

Create Table Vehiculos_Auditoria_Delete(
    AuditoriaID INT PRIMARY KEY IDENTITY,
    VehiculoID INT, 
    Tipo VARCHAR(50), 
    Placa VARCHAR(20), 
    Capacidad DECIMAL(10, 2),
    Fecha_Auditoria DATETIME DEFAULT GETDATE(), 
);

Create Table Vehiculos_Auditoria_Update(
    AuditoriaID INT PRIMARY KEY IDENTITY, 
    VehiculoID INT, 

    Tipo_Anterior VARCHAR(50), 
    Tipo_Nuevo VARCHAR(50), 

    Placa_Anterior VARCHAR(20), 
    Placa_Nuevo VARCHAR(20), 

    Capacidad_Anterior DECIMAL(10, 2), 
    Capacidad_Nuevo DECIMAL(10, 2), 

    Fecha_Auditoria DATETIME DEFAULT GETDATE(), 
);

-- AUDITORIA PEDIDOS
Create Table Pedidos_Auditoria_Insert(
    AuditoriaID INT PRIMARY KEY IDENTITY, 
    PedidoID INT, 
    ClienteID INT, 
    Fecha_Pedido DATETIME, 
    Direccion_Entrega VARCHAR(150),
    Estado VARCHAR(20), 
    Total DECIMAL(10, 2), 
    Fecha_Auditoria DATETIME DEFAULT GETDATE()
);

Create Table Pedidos_Auditoria_Delete(
    AuditoriaID INT PRIMARY KEY IDENTITY, 
    PedidoID INT, 
    ClienteID INT, 
    Fecha_Pedido DATETIME,
    Direccion_Entrega VARCHAR(150), 
    Estado VARCHAR(20),
    Total DECIMAL(10, 2), 
    Fecha_Auditoria DATETIME DEFAULT GETDATE(),
);

Create Table Pedidos_Auditoria_Update(
    AuditoriaID INT PRIMARY KEY IDENTITY, 
    PedidoID INT, 
    ClienteID INT, 
    Fecha_Pedido DATETIME, 

    Direccion_Entrega_Anterior VARCHAR(150), 
    Direccion_Entrega_Nuevo VARCHAR(150), 

    Estado_Anterior VARCHAR(20), 
    Estado_Nuevo VARCHAR(20), 

    Total_Anterior DECIMAL(10, 2), 
    Total_Nuevo DECIMAL(10, 2), 

    Fecha_Auditoria DATETIME DEFAULT GETDATE()
);

--  AUDITORIA DETALLE PEDIDO
CREATE TABLE Detalle_Auditoria_Insert(
    AuditoriaID INT PRIMARY KEY IDENTITY,
    DetalleID INT,
    PedidoID INT,
    Producto VARCHAR(100),
    Cantidad INT,
    Precio_Unitario DECIMAL(10, 2),
    Subtotal DECIMAL(10, 2),
    Fecha_Auditoria DATETIME DEFAULT GETDATE()
);

CREATE TABLE Detalle_Auditoria_Delete(
    AuditoriaID INT PRIMARY KEY IDENTITY,
    DetalleID INT,
    PedidoID INT,
    Producto VARCHAR(100),
    Cantidad INT,
    Precio_Unitario DECIMAL(10, 2),
    Subtotal DECIMAL(10, 2),
    Fecha_Auditoria DATETIME DEFAULT GETDATE()
);

CREATE TABLE Detalle_Auditoria_Update(
    AuditoriaID INT PRIMARY KEY IDENTITY,
    DetalleID INT,
    PedidoID INT,

    Producto_Anterior VARCHAR(100),
    Producto_Nuevo VARCHAR(100),

    Cantidad_Anterior INT,
    Cantidad_Nuevo INT,

    Precio_Unitario_Anterior DECIMAL(10, 2),
    Precio_Unitario_Nuevo DECIMAL(10, 2),

    Subtotal_Anterior DECIMAL(10, 2),
    Subtotal_Nuevo DECIMAL(10, 2),

    Fecha_Auditoria DATETIME DEFAULT GETDATE()
);

-- AUDITORIA ENTREGAS
CREATE TABLE Entregas_Auditoria_Insert(
    AuditoriaID INT PRIMARY KEY IDENTITY,
    EntregaID INT,
    PedidoID INT,
    Repartidor INT,
    VehiculoID INT,
    Fecha_Salida DATETIME,
    Fecha_Entrega DATETIME,
    Estado VARCHAR(20),
    Evidencia_Entrega VARBINARY(MAX),
    Fecha_Auditoria DATETIME DEFAULT GETDATE()
);

CREATE TABLE Entregas_Auditoria_Delete(
    AuditoriaID INT PRIMARY KEY IDENTITY,
    EntregaID INT,
    PedidoID INT,
    Repartidor INT,
    VehiculoID INT,
    Fecha_Salida DATETIME,
    Fecha_Entrega DATETIME,
    Estado VARCHAR(20),
    Evidencia_Entrega VARBINARY(MAX),
    Fecha_Auditoria DATETIME DEFAULT GETDATE()
);

CREATE TABLE Entregas_Auditoria_Update(
    AuditoriaID INT PRIMARY KEY IDENTITY,
    EntregaID INT,
    PedidoID INT,

    Repartidor_Anterior INT,
    Repartidor_Nuevo INT,

    VehiculoID_Anterior INT,
    VehiculoID_Nuevo INT,

    Fecha_Salida_Anterior DATETIME,
    Fecha_Salida_Nuevo DATETIME,

    Fecha_Entrega_Anterior DATETIME,
    Fecha_Entrega_Nuevo DATETIME,

    Estado_Anterior VARCHAR(20),
    Estado_Nuevo VARCHAR(20),

    Evidencia_Entrega VARBINARY(MAX),
    Fecha_Auditoria DATETIME DEFAULT GETDATE()
);

-- AUDITORIA PAGOS
CREATE TABLE Pagos_Auditoria_Insert(
    AuditoriaID INT PRIMARY KEY IDENTITY,
    PagoID INT,
    PedidoID INT,
    Fecha_Pago DATE,
    Metodo_Pago VARCHAR(30),
    Referencia_Pago VARBINARY(MAX),
    Monto DECIMAL(10, 2),
    Fecha_Auditoria DATETIME DEFAULT GETDATE()
);

CREATE TABLE Pagos_Auditoria_Delete(
    AuditoriaID INT PRIMARY KEY IDENTITY,
    PagoID INT,
    PedidoID INT,
    Fecha_Pago DATE,
    Metodo_Pago VARCHAR(30),
    Referencia_Pago VARBINARY(MAX),
    Monto DECIMAL(10, 2),
    Fecha_Auditoria DATETIME DEFAULT GETDATE()
);

CREATE TABLE Pagos_Auditoria_Update(
    AuditoriaID INT PRIMARY KEY IDENTITY,
    PagoID INT,
    PedidoID INT,

    Fecha_Pago_Anterior DATE,
    Fecha_Pago_Nuevo DATE,

    Metodo_Pago_Anterior VARCHAR(30),
    Metodo_Pago_Nuevo VARCHAR(30),

    Referencia_Pago VARBINARY(MAX),
    Monto DECIMAL(10, 2),
    Fecha_Auditoria DATETIME DEFAULT GETDATE()
);
GO

-- CIFRADO
CREATE MASTER KEY ENCRYPTION BY PASSWORD = '123456789Segura!';
GO

CREATE CERTIFICATE CertificadoProyecto
WITH SUBJECT = 'Certificado Seguridad';
GO

CREATE SYMMETRIC KEY LlaveSimetricaProyecto
WITH ALGORITHM = AES_256
ENCRYPTION BY CERTIFICATE CertificadoProyecto;
GO

-- SECUENCIAS
CREATE SEQUENCE seq_pedidos START WITH 1000 INCREMENT BY 1;
CREATE SEQUENCE seq_pagos START WITH 1 INCREMENT BY 1;

-- INDICES
CREATE UNIQUE INDEX idx_email ON Clientes(Email);
CREATE INDEX idx_pedidos_fecha ON Pedidos(Fecha_Pedido);
CREATE INDEX idx_pedidos_estado ON Pedidos(Estado);
CREATE INDEX idx_entregas_estado ON Entregas(Estado);
GO

-- TRIGGERS AUDITORIA GENERALES
-- TRIGGERS CLIENTES
CREATE TRIGGER trg_clientes_insert
ON Clientes 
AFTER INSERT
AS
BEGIN
    INSERT INTO Clientes_Auditoria_Insert (
         ClienteID, 
        Nombre_Completo,
        Email, 
        Telefono, 
        Direccion, 
        Tipo_Documento,
        Numero_Documento, 
        Fecha_Registro,
        Fecha_Auditoria  
    )
    SELECT
        ClienteID, 
        Nombre_Completo,
        Email, 
        Telefono, 
        Direccion, 
        Tipo_Documento,
        Numero_Documento, 
        Fecha_Registro,
        GETDATE()
    FROM inserted
END
GO

CREATE TRIGGER trg_clientes_delete
ON Clientes
AFTER DELETE
AS
BEGIN
    INSERT INTO Clientes_Auditoria_Delete(
         ClienteID, 
        Nombre_Completo,
        Email, 
        Telefono, 
        Direccion, 
        Tipo_Documento,
        Numero_Documento, 
        Fecha_Registro,
        Fecha_Auditoria  
    )
    SELECT
        ClienteID, 
        Nombre_Completo,
        Email, 
        Telefono, 
        Direccion, 
        Tipo_Documento,
        Numero_Documento, 
        Fecha_Registro,
        GETDATE()
    FROM deleted
END
GO

CREATE TRIGGER trg_clientes_update
ON Clientes
AFTER UPDATE
AS
BEGIN
    INSERT INTO Clientes_Auditoria_Update(
        ClienteID,
        Nombre_Completo_Anterior, Nombre_Completo_Nuevo,
        Email_Anterior, Email_Nuevo,
        Telefono_Anterior, Telefono_Nuevo,
        Direccion_Anterior, Direccion_Nuevo,
        Tipo_Documento_Anterior, Tipo_Documento_Nuevo,
        Numero_Documento_Anterior, Numero_Documento_Nuevo,
        Fecha_Registro, Fecha_Auditoria
    )
    SELECT
        d.ClienteID,

        d.Nombre_Completo, i.Nombre_Completo,
        d.Email, i.Email,
        d.Telefono, i.Telefono,
        d.Direccion, i.Direccion,
        d.Tipo_Documento, i.Tipo_Documento,
        d.Numero_Documento, i.Numero_Documento,
        d.Fecha_Registro,
        GETDATE()
    FROM deleted d
    INNER JOIN inserted i ON d.ClienteID = i.ClienteID
END
GO

-- TRIGGERS REPARTIDORES
CREATE TRIGGER trg_Repartidores_Insert
ON Repartidores
AFTER INSERT
AS
BEGIN
    INSERT INTO Repartidores_Auditoria_Insert(
        RepartidorID, 
        Nombre_Completo, 
        Licencia_Conducir, 
        Telefono, 
        Usuario, 
        Contraseña,
        Fecha_Auditoria
        )
    SELECT
        RepartidorID, 
        Nombre_Completo, 
        Licencia_Conducir, 
        Telefono, 
        Usuario, 
        Contrasena,
        GETDATE()
    FROM inserted
END
GO

CREATE TRIGGER trg_Repartidores_Delete
ON Repartidores
AFTER DELETE
AS
BEGIN
    INSERT INTO Repartidores_Auditoria_Delete(
        RepartidorID, 
        Nombre_Completo, 
        Licencia_Conducir, 
        Telefono, 
        Usuario, 
        Contraseña,
        Fecha_Auditoria
        )
    SELECT
        RepartidorID, 
        Nombre_Completo, 
        Licencia_Conducir, 
        Telefono, 
        Usuario, 
        Contrasena,
        GETDATE()
    FROM deleted
END
GO

CREATE TRIGGER trg_Repartidores_Update
ON Repartidores
AFTER UPDATE
AS
BEGIN
    INSERT INTO Repartidores_Auditoria_Update(
        RepartidorID,
        Nombre_Completo_Anterior, Nombre_Completo_Nuevo,
        Licencia_Conducir_Anterior, Licencia_Conducir_Nuevo,
        Telefono_Anterior, Telefono_Nuevo,
        Usuario_Anterior, Usuario_Nuevo,
        Contraseña_Anterior, Contraseña_Nuevo,
        Fecha_Auditoria
    )
    SELECT
        d.RepartidorID,
        d.Nombre_Completo, i.Nombre_Completo,
        d.Licencia_Conducir, i.Licencia_Conducir,
        d.Telefono, i.Telefono,
        d.Usuario, i.Usuario,
        d.Contrasena, i.Contrasena,
        GETDATE()
    FROM deleted d
    INNER JOIN inserted i ON d.RepartidorID = i.RepartidorID
END
GO

-- TRIGGER VEHICULOS
CREATE TRIGGER trg_Vehiculos_Insert
ON Vehiculos
AFTER INSERT
AS
BEGIN
    INSERT INTO Vehiculos_Auditoria_Insert(
        VehiculoID,
        Tipo, 
        Placa, 
        Capacidad, 
        Fecha_Auditoria 
    )
    SELECT
        VehiculoID,
        Tipo,
        Placa,
        Capacidad,
        GETDATE()
    FROM inserted
END
GO

CREATE TRIGGER trg_Vehiculo_Delete
ON Vehiculos
AFTER DELETE
AS
BEGIN
    INSERT INTO Vehiculos_Auditoria_Delete(
        VehiculoID,
        Tipo, 
        Placa, 
        Capacidad, 
        Fecha_Auditoria 
    )
    SELECT
        VehiculoID,
        Tipo,
        Placa,
        Capacidad,
        GETDATE()
    FROM deleted
END
GO

CREATE TRIGGER trg_Vehciulo_Update
ON Vehiculos
AFTER UPDATE
AS
BEGIN
    INSERT INTO Vehiculos_Auditoria_Update(
        VehiculoID,
        Tipo_Anterior, Tipo_Nuevo,
        Placa_Anterior, Placa_Nuevo,
        Capacidad_Anterior, Capacidad_Nuevo,
        Fecha_Auditoria
    )
    SELECT
        d.VehiculoID,
        d.Tipo, i.Tipo,
        d.Placa, i.Placa,
        d.Capacidad, i.Capacidad,
        GETDATE()
    FROM deleted d
    INNER JOIN inserted i ON d.VehiculoID = i.VehiculoID
END
GO

-- TRIGGER PEDIDOS
CREATE TRIGGER trg_Pedidos_Insert
ON Pedidos
AFTER INSERT
AS
BEGIN
    INSERT INTO Pedidos_Auditoria_Insert(
        PedidoID,
        ClienteID, 
        Fecha_Pedido, 
        Direccion_Entrega,
        Estado, 
        Total, 
        Fecha_Auditoria
    )
    SELECT
        PedidoID,
        ClienteID,
        Fecha_Pedido,
        Direccion_Entrega,
        Estado,
        Total,
        GETDATE()
    FROM inserted
END
GO

CREATE TRIGGER trg_Pedidos_Delete
ON Pedidos
AFTER DELETE
AS
BEGIN
    INSERT INTO Pedidos_Auditoria_Delete(
        PedidoID,
        ClienteID, 
        Fecha_Pedido, 
        Direccion_Entrega,
        Estado, 
        Total, 
        Fecha_Auditoria
    )
    SELECT
        PedidoID,
        ClienteID,
        Fecha_Pedido,
        Direccion_Entrega,
        Estado,
        Total,
        GETDATE()
    FROM deleted
END
GO

CREATE TRIGGER trg_Pedidos_Update
ON Pedidos
AFTER UPDATE
AS
BEGIN
    INSERT INTO Pedidos_Auditoria_Update(
        PedidoID,
        ClienteID,
        Fecha_Pedido,
        Direccion_Entrega_Anterior, Direccion_Entrega_Nuevo,
        Estado_Anterior, Estado_Nuevo,
        Total_Anterior, Total_Nuevo,
        Fecha_Auditoria
    )
    SELECT
        d.PedidoID,
        d.ClienteID,
        d.Fecha_Pedido,
        d.Direccion_Entrega,i.Direccion_Entrega,
        d.Estado, i.Estado,
        d.Total, i.Total,
        GETDATE()
    FROM deleted d
    INNER JOIN inserted i ON d.PedidoID = i.PedidoID
END
GO

-- TRIGGER DETALLE PEDIDO
CREATE TRIGGER trg_DetallePedido_Insert
ON Detalle_Pedido
AFTER INSERT
AS
BEGIN
    INSERT INTO Detalle_Auditoria_Insert(
        DetalleID,
        Producto,
        Cantidad,
        Precio_Unitario,
        Subtotal,
        Fecha_Auditoria
    )
    SELECT
        DetalleID,
        Producto,
        Cantidad,
        Precio_Unitario,
        Subtotal,
        GETDATE()
    FROM inserted
END
GO

CREATE TRIGGER trg_DetallePedido_Delete
ON Detalle_Pedido
AFTER DELETE
AS
BEGIN
    INSERT INTO Detalle_Auditoria_Delete(
        DetalleID,
        Producto,
        Cantidad,
        Precio_Unitario,
        Subtotal,
        Fecha_Auditoria
    )
    SELECT
        DetalleID,
        Producto,
        Cantidad,
        Precio_Unitario,
        Subtotal,
        GETDATE()
    FROM deleted
END
GO

CREATE TRIGGER trg_DetallePedido_Update
ON Detalle_Pedido
AFTER UPDATE
AS
BEGIN
    INSERT INTO Detalle_Auditoria_Update(
        DetalleID,
        PedidoID,
        Producto_Anterior, Producto_Nuevo,
        Cantidad_Anterior, Cantidad_Nuevo,
        Precio_Unitario_Anterior, Precio_Unitario_Nuevo,
        Subtotal_Anterior, Subtotal_Nuevo,
        Fecha_Auditoria
    )
    SELECT
        d.DetalleID,
        d.PedidoID,
        d.Producto, i.Producto,
        d.Cantidad, i.Cantidad,
        d.Precio_Unitario, i.Precio_Unitario,
        d.Subtotal, i.Subtotal,
        GETDATE()
    FROM deleted d
    INNER JOIN inserted i ON d.DetalleID = i.DetalleID
END
GO

-- TRIGGER ENTREGAS
CREATE TRIGGER trg_Entregas_Insert
ON Entregas
AFTER INSERT
AS
BEGIN
    INSERT INTO Entregas_Auditoria_Insert(
        EntregaID,
        PedidoID,
        Repartidor,
        VehiculoID,
        Fecha_Salida,
        Fecha_Entrega,
        Estado,
        Evidencia_Entrega,
        Fecha_Auditoria
    )
    SELECT
        EntregaID,
        PedidoID,
        RepartidorID,
        VehiculoID,
        Fecha_Salida,
        Fecha_Entrega,
        Estado,
        Evidencia_Entrega,
        GETDATE()
    FROM inserted
END
GO

CREATE TRIGGER trg_Entregas_Delete
ON Entregas
AFTER DELETE
AS
BEGIN
    INSERT INTO Entregas_Auditoria_Delete(
        EntregaID,
        PedidoID,
        Repartidor,
        VehiculoID,
        Fecha_Salida,
        Fecha_Entrega,
        Estado,
        Evidencia_Entrega,
        Fecha_Auditoria
    )
    SELECT
        EntregaID,
        PedidoID,
        RepartidorID,
        VehiculoID,
        Fecha_Salida,
        Fecha_Entrega,
        Estado,
        Evidencia_Entrega,
        GETDATE()
    FROM deleted
END
GO

CREATE TRIGGER trg_Entregas_Update
ON Entregas
AFTER UPDATE
AS
BEGIN
    INSERT INTO Entregas_Auditoria_Update(
        EntregaID,
        PedidoID,
        Repartidor_Anterior, Repartidor_Nuevo,
        VehiculoID_Anterior, VehiculoID_Nuevo,
        Fecha_Salida_Anterior, Fecha_Salida_Nuevo,
        Fecha_Entrega_Anterior, Fecha_Entrega_Nuevo,
        Estado_Anterior, Estado_Nuevo,
        Evidencia_Entrega,
        Fecha_Auditoria
    )
    SELECT
        d.EntregaID,
        d.PedidoID,
        d.RepartidorID, i.RepartidorID,
        d.VehiculoID, i.VehiculoID,
        d.Fecha_Salida, i.Fecha_Salida,
        d.Fecha_Entrega, i.Fecha_Entrega,
        d.Estado, i.Estado,
        d.Evidencia_Entrega,
        GETDATE()
    FROM deleted d
    INNER JOIN inserted i ON d.EntregaID = i.EntregaID
END
GO

-- TRIGGER PAGOS
CREATE TRIGGER trg_Pagos_Insert
ON Pagos
AFTER INSERT
AS
BEGIN
    INSERT INTO Pagos_Auditoria_Insert(
        PagoID,
        PedidoID,
        Fecha_Pago,
        Metodo_Pago,
        Referencia_Pago,
        Monto,
        Fecha_Auditoria
    )
    SELECT
        PagoID,
        PedidoID,
        Fecha_Pago,
        Metodo_Pago,
        Referencia_Pago,
        Monto,
        GETDATE()
    FROM inserted
END
GO

CREATE TRIGGER trg_Pagos_Delete
ON Pagos
AFTER DELETE
AS
BEGIN
    INSERT INTO Pagos_Auditoria_Delete(
        PagoID,
        PedidoID,
        Fecha_Pago,
        Metodo_Pago,
        Referencia_Pago,
        Monto,
        Fecha_Auditoria
    )
    SELECT
        PagoID,
        PedidoID,
        Fecha_Pago,
        Metodo_Pago,
        Referencia_Pago,
        Monto,
        GETDATE()
    FROM deleted
END
GO

CREATE TRIGGER trg_Pagos_Update
ON Pagos
AFTER UPDATE
AS
BEGIN
    INSERT INTO Pagos_Auditoria_Update(
        PagoID,
        PedidoID,
        Fecha_Pago_Anterior, Fecha_Pago_Nuevo,
        Metodo_Pago_Anterior, Metodo_Pago_Nuevo,
        Referencia_Pago,
        Monto,
        Fecha_Auditoria
    )
    SELECT
        d.PagoID,
        d.PedidoID,
        d.Fecha_Pago, i.Fecha_Pago,
        d.Metodo_Pago, i.Metodo_Pago,
        d.Referencia_Pago,
        d.Monto,
        GETDATE()
    FROM deleted d
    INNER JOIN inserted i ON d.PagoID = i.PagoID
END
GO

-- TRIGGER VALIDACION REPARTIDOR Y VEHICULO DISPONIBLES
CREATE TRIGGER trg_validar_disponibilidad
ON Entregas
AFTER INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN Repartidores r ON i.RepartidorID = r.RepartidorID
        WHERE r.Estado <> 'Activo'
    )
    BEGIN
        RAISERROR('Repartidor no disponible',16,1);
        RETURN;
    END

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN Vehiculos v ON i.VehiculoID = v.VehiculoID
        WHERE v.Estado <> 'Disponible'
    )
    BEGIN
        RAISERROR('Vehiculo no disponible',16,1);
        RETURN;
    END

    INSERT INTO Entregas (
        PedidoID,
        RepartidorID,
        VehiculoID,
        Fecha_Salida,
        Fecha_Entrega,
        Estado,
        Evidencia_Entrega
    )
    SELECT 
        PedidoID,
        RepartidorID,
        VehiculoID,
        Fecha_Salida,
        Fecha_Entrega,
        Estado,
        Evidencia_Entrega
    FROM inserted;
END;
GO

-- TRIGGER AUTOMATICO DE ESTADO DEL PEDIDO
CREATE TRIGGER trg_Actualizar_Estado_Pedido
ON Entregas
AFTER UPDATE
AS
BEGIN
    UPDATE p
    SET Estado = 'Entregado' 
    FROM Pedidos p
    INNER JOIN inserted i ON p.PedidoID = i.PedidoID
    WHERE i.Estado = 'Entregado'
END;
GO

-- REGISTAR CLIENTES CIFRADO
CREATE PROCEDURE sp_registrar_cliente
    @Nombre VARCHAR(100),
    @Email VARCHAR(100),
    @Telefono VARCHAR(20),
    @Direccion VARCHAR(150),
    @TipoDocumento VARCHAR(20),
    @NumeroDocumento VARCHAR(50)
AS
BEGIN
    OPEN SYMMETRIC KEY LlaveSimetricaProyecto
    DECRYPTION BY CERTIFICATE CertificadoProyecto;

    INSERT INTO Clientes (
        Nombre_Completo,
        Email,
        Telefono,
        Direccion,
        Tipo_Documento,
        Numero_Documento,
        Fecha_Registro
    )
    VALUES (
        @Nombre,
        @Email,
        @Telefono,
        @Direccion,
        @TipoDocumento,
        EncryptByKey(Key_GUID('LlaveSimetricaProyecto'), @NumeroDocumento),
        GETDATE()
    );

    CLOSE SYMMETRIC KEY LlaveSimetricaProyecto;
END;
GO

-- REGISTRAR REPARTIDORES
CREATE PROCEDURE sp_registrar_repartidor
    @Nombre VARCHAR(100),
    @Licencia VARCHAR(50),
    @Telefono VARCHAR(20),
    @Usuario VARCHAR(50),
    @Pass VARCHAR(50),
    @Rol VARCHAR(20)
AS
BEGIN
    OPEN SYMMETRIC KEY LlaveSimetricaProyecto
    DECRYPTION BY CERTIFICATE CertificadoProyecto;

    INSERT INTO Repartidores (
        Nombre_Completo,
        Licencia_Conducir,
        Telefono,
        Usuario,
        Contrasena,
        Estado
    )
    VALUES (
        @Nombre,
        EncryptByKey(Key_GUID('LlaveSimetricaProyecto'), @Licencia),
        @Telefono,
        @Usuario,
        EncryptByKey(Key_GUID('LlaveSimetricaProyecto'), @Pass),
        'Activo'
    );

    CLOSE SYMMETRIC KEY LlaveSimetricaProyecto;
END;
GO

-- PAGOS CIFRADO
CREATE PROCEDURE sp_registrar_pago
    @PedidoID INT,
    @Metodo VARCHAR(30),
    @Referencia VARCHAR(100),
    @Monto DECIMAL(10,2)
AS
BEGIN
    OPEN SYMMETRIC KEY LlaveSimetricaProyecto
    DECRYPTION BY CERTIFICATE CertificadoProyecto;

    INSERT INTO Pagos (
        PedidoID,
        Fecha_Pago,
        Metodo_Pago,
        Referencia_Pago,
        Monto
    )
    VALUES (
        @PedidoID,
        GETDATE(),
        @Metodo,
        EncryptByKey(Key_GUID('LlaveSimetricaProyecto'), @Referencia),
        @Monto
    );

    CLOSE SYMMETRIC KEY LlaveSimetricaProyecto;
END;
GO

-- GENERAR PEDIDO
CREATE PROCEDURE sp_generar_pedido
    @ClienteID INT,
    @Direccion VARCHAR(150),
    @Total DECIMAL(10,2)
AS
BEGIN
    DECLARE @PedidoID INT = NEXT VALUE FOR seq_pedidos;

    INSERT INTO Pedidos (
        PedidoID, ClienteID, Fecha_Pedido, Direccion_Entrega, Estado, Total
    )
    VALUES (
        @PedidoID, @ClienteID, GETDATE(), @Direccion, 'Pendiente', @Total
    );
END;
GO

-- REPORTE ZONA
CREATE PROCEDURE sp_reporte_entregas_zona
AS
BEGIN
    SELECT 
        Direccion_Entrega,
        COUNT(*) AS TotalEntregas
    FROM Pedidos
    GROUP BY Direccion_Entrega;
END;
GO

-- EVIDENCIA CIFRADA
CREATE PROCEDURE sp_insertar_entrega
    @PedidoID INT,
    @RepartidorID INT,
    @VehiculoID INT,
    @Evidencia VARBINARY(MAX)
AS
BEGIN
    OPEN SYMMETRIC KEY LlaveSimetricaProyecto
    DECRYPTION BY CERTIFICATE CertificadoProyecto;

    INSERT INTO Entregas (
        PedidoID,
        RepartidorID,
        VehiculoID,
        Estado,
        Evidencia_Entrega
    )
    VALUES (
        @PedidoID,
        @RepartidorID,
        @VehiculoID,
        'En camino',
        EncryptByKey(Key_GUID('LlaveSimetricaProyecto'), @Evidencia)
    );

    CLOSE SYMMETRIC KEY LlaveSimetricaProyecto;
END;
GO

-- PROCEDIMIENTO OBLIGATORIO
CREATE PROCEDURE sp_asignar_repartidor
AS
BEGIN
    SELECT TOP 1 RepartidorID
    FROM Repartidores
    WHERE Estado = 'Activo'
    ORDER BY NEWID();
END;
GO

-- TRANSACCIONES
drop procedure sp_proceso_completo
CREATE PROCEDURE sp_proceso_completo
    @ClienteID INT,
    @Direccion VARCHAR(150),
    @Total DECIMAL(10,2),
    @MetodoPago VARCHAR(30)
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @PedidoID INT = NEXT VALUE FOR seq_pedidos;

        INSERT INTO Pedidos (
            PedidoID, ClienteID, Fecha_Pedido, Direccion_Entrega, Estado, Total
        ) VALUES (
            @PedidoID, @ClienteID, GETDATE(), @Direccion, 'Pendiente', @Total
        );

        DECLARE @RepartidorID INT;
        DECLARE @VehiculoID INT;

        SELECT TOP 1 @RepartidorID = RepartidorID
        FROM Repartidores
        WHERE Estado = 'Activo';

        SELECT TOP 1 @VehiculoID = VehiculoID
        FROM Vehiculos
        WHERE Estado = 'Disponible';

        INSERT INTO Entregas (
            PedidoID,
            RepartidorID,
            VehiculoID,
            Fecha_Salida,
            Fecha_Entrega,
            Estado,
            Evidencia_Entrega
        )
        VALUES (
            @PedidoID,
            @RepartidorID,
            @VehiculoID,
            GETDATE(),
            NULL,
            'En camino',
            NULL
        );

        UPDATE Vehiculos
        SET Estado = 'Ocupado'
        WHERE VehiculoID = @VehiculoID;

        UPDATE Repartidores
        SET Estado = 'Ocupado'
        WHERE RepartidorID = @RepartidorID;

        DECLARE @PagoID INT = NEXT VALUE FOR seq_pagos;

        INSERT INTO Pagos (
            PagoID, PedidoID, Fecha_Pago, Metodo_Pago, Referencia_Pago, Monto
        ) VALUES (
            @PagoID, @PedidoID, GETDATE(), @MetodoPago, NULL, @Total
        );
        COMMIT;
        SELECT 
            @PedidoID AS PedidoID,
            @RepartidorID AS RepartidorID,
            @VehiculoID AS VehiculoID;
    END TRY
    BEGIN CATCH
        INSERT INTO Errores (Mensaje, Procedimiento)
        VALUES (ERROR_MESSAGE(), 'sp_proceso_completo');

        ROLLBACK;
    END CATCH
END;
GO

-- PIVOT
CREATE VIEW vw_entregas_mes AS
SELECT * FROM (
    SELECT MONTH(Fecha_Entrega) Mes FROM Entregas
) t
PIVOT (
    COUNT(Mes)
    FOR Mes IN ([1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12])
) p;
GO

-- CASE
CREATE VIEW vw_clientes_tipo AS
SELECT 
    ClienteID,
    COUNT(*) TotalPedidos,
    CASE 
        WHEN COUNT(*) >= 10 THEN 'Frecuente'
        WHEN COUNT(*) >= 5 THEN 'Regular'
        ELSE 'Nuevo'
    END Tipo
FROM Pedidos
GROUP BY ClienteID;
GO

-- RANKING
CREATE VIEW vw_ranking_repartidores AS
SELECT 
    RepartidorID,
    COUNT(*) Entregas,
    RANK() OVER (ORDER BY COUNT(*) DESC) Ranking
FROM Entregas
GROUP BY RepartidorID;

-- CLIENTES DESCIFRADO
CREATE VIEW vw_clientes_descifrado AS
SELECT 
    ClienteID,
    Nombre_Completo,
    CONVERT(VARCHAR, DecryptByKey(Numero_Documento)) AS Documento
FROM Clientes;
GO

-- JOIN
SELECT 
    p.PedidoID,
    c.Nombre_Completo Cliente,
    r.Nombre_Completo Repartidor,
    v.Tipo Vehiculo
FROM Pedidos p
JOIN Clientes c ON p.ClienteID = c.ClienteID
LEFT JOIN Entregas e ON p.PedidoID = e.PedidoID
LEFT JOIN Repartidores r ON e.RepartidorID = r.RepartidorID
LEFT JOIN Vehiculos v ON e.VehiculoID = v.VehiculoID;

-- FRAGMENTACION
SELECT * INTO Pedidos_Entregados
FROM Pedidos WHERE Estado = 'Entregado';

SELECT * INTO Pedidos_Pendientes
FROM Pedidos WHERE Estado = 'Pendiente';

SELECT * FROM Clientes
go

CREATE PROCEDURE sp_obtener_clientes
AS
BEGIN
    SELECT 
        ClienteID,
        Nombre_Completo,
        Email,
        Telefono,
        Direccion,
        Tipo_Documento,
        Fecha_Registro
    FROM Clientes;
END;
GO


CREATE PROCEDURE sp_login_repartidor
    @Usuario VARCHAR(50),
    @Pass VARCHAR(50)
AS
BEGIN
    OPEN SYMMETRIC KEY LlaveSimetricaProyecto
    DECRYPTION BY CERTIFICATE CertificadoProyecto;

    SELECT 
        RepartidorID,
        Nombre_Completo,
        Usuario,
        Estado,
        Rol
    FROM Repartidores
    WHERE Usuario = @Usuario
    AND CONVERT(VARCHAR, DecryptByKey(Contrasena)) = @Pass;

    CLOSE SYMMETRIC KEY LlaveSimetricaProyecto;
END;
GO

EXEC sp_registrar_repartidor
    @Nombre = 'Admin',
    @Licencia = 'ABC123',
    @Telefono = '1234567890',
    @Usuario = 'admin',
    @Pass = '1234';
GO

CREATE PROCEDURE sp_obtener_pedidos
AS
BEGIN
    SELECT 
        p.PedidoID,
        c.Nombre_Completo AS Cliente,
        p.Direccion_Entrega,
        p.Estado,
        p.Total
    FROM Pedidos p
    JOIN Clientes c ON p.ClienteID = c.ClienteID;
END;
GO

SELECT * FROM Clientes
SELECT * FROM Repartidores

INSERT INTO Vehiculos (Tipo, Placa, Capacidad, Estado)
VALUES ('Moto', 'ABC123', 50, 'Disponible');

EXEC sp_proceso_completo
    @ClienteID = 1,
    @Direccion = 'CDMX Centro',
    @Total = 250.50,
    @MetodoPago = 'Efectivo';

SELECT * FROM Pedidos
SELECT * FROM Entregas
SELECT * FROM Pagos

SELECT * FROM Errores ORDER BY Fecha DESC;

DECLARE @PedidoID INT;

INSERT INTO Pedidos (
    ClienteID,
    Fecha_Pedido,
    Direccion_Entrega,
    Estado,
    Total
)
VALUES (
    1,
    GETDATE(),
    'CDMX',
    'Pendiente',
    200
);

SET @PedidoID = SCOPE_IDENTITY();

SELECT @PedidoID AS PedidoGenerado;
GO

CREATE PROCEDURE sp_pedidos_por_repartidor
    @RepartidorID INT
AS
BEGIN
    SELECT 
        p.PedidoID,
        e.EntregaID,
        c.Nombre_Completo AS Cliente,
        p.Direccion_Entrega,
        p.Total,
        e.Estado as Estado
    FROM Pedidos p
    JOIN Entregas e ON p.PedidoID = e.PedidoID
    JOIN Clientes c ON p.ClienteID = c.ClienteID
    WHERE e.RepartidorID = @RepartidorID;
END;
GO

CREATE PROCEDURE sp_actualizar_estado_entrega
    @EntregaID INT,
    @Estado NVARCHAR(20)
AS
BEGIN
    UPDATE Entregas
    SET 
        Estado = @Estado,
        Fecha_Salida = CASE 
            WHEN @Estado = 'En camino' THEN GETDATE()
            ELSE Fecha_Salida
        END,
        Fecha_Entrega = CASE 
            WHEN @Estado = 'Entregado' THEN GETDATE()
            ELSE Fecha_Entrega
        END
    WHERE EntregaID = @EntregaID;
END;
GO

CREATE PROCEDURE sp_login_cliente
    @Nombre NVARCHAR(100),
    @Documento NVARCHAR(50)
AS
BEGIN
    OPEN SYMMETRIC KEY LlaveSimetricaProyecto
    DECRYPTION BY CERTIFICATE CertificadoProyecto;

    SELECT 
        ClienteID,
        Nombre_Completo,
        Email
    FROM Clientes
    WHERE 
        Nombre_Completo = @Nombre
        AND CONVERT(VARCHAR(50), DECRYPTBYKEY(Numero_Documento)) = @Documento;

    CLOSE SYMMETRIC KEY LlaveSimetricaProyecto;
END;
GO

EXEC sp_login_cliente 'Valeria Rivero', 'QWERTYUIOP'

CREATE PROCEDURE sp_pedidos_cliente
    @ClienteID INT
AS
BEGIN
    SELECT 
        p.PedidoID,
        p.Direccion_Entrega,
        e.Estado,  
        p.Total
    FROM Pedidos p
    JOIN Entregas e ON p.PedidoID = e.PedidoID
    WHERE p.ClienteID = @ClienteID
END;

SELECT * FROM Entregas
SELECT * FROM Pedidos
SELECT * FROM Clientes