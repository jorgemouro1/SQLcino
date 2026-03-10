CREATE TABLE Clientes(
cod_cliente char(2) NOT NULL,
Nombre char (30) NOT NULL,
Telefono char(9) NOT NULL,
Credito SMALLMONEY,
Debe SMALLMONEY,
Haber SMALLMONEY,
Deuda AS Debe - Haber PERSISTED, 
Fecha_inicio DATE NOT NULL,

CONSTRAINT PKCLIENTE Primary Key (cod_cliente),
CONSTRAINT CHK_TLF CHECK(Telefono LIKE'[0-9][0-9][0-9]-[0-9][0-9][0-9][0-9][0-9][0-9]'),
CONSTRAINT CHK_DEUDA CHECK(Deuda<Credito),
CONSTRAINT CHK_ANTIGUO CHECK(Fecha_inicio < GETDATE())
);

CREATE TABLE Productos(
cod_producto smallint IDENTITY (200,2) NOT NULL,
Descripcion char (30) NOT NULL,
Precio_actual smallmoney ,
Stock smallint ,
Valor_stock AS Precio_actual * Stock ,

CONSTRAINT PKPRODUCTOS Primary Key (cod_producto),
)

CREATE TABLE Pedidos(
cod_cliente char(2) NOT NULL,
Fecha DATETIME NOT NULL,
cod_producto smallint NOT NULL,
Unidades tinyint NOT NULL,

CONSTRAINT FKPEDIDOCLIENTE Foreign Key (cod_cliente) references Clientes on UPDATE CASCADE ON DELETE CASCADE,
CONSTRAINT FKPEDIDOPRODUCTO Foreign Key (cod_producto) references Productos on UPDATE CASCADE ON DELETE NO ACTION,
CONSTRAINT PKPEDIDO Primary Key (cod_cliente, Fecha),
)