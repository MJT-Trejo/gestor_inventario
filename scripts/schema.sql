CREATE TABLE "insumos" (
	"insumo_id"	INTEGER NOT NULL,
	"nombre" TEXT NOT NULL UNIQUE,
	"descripcion" TEXT,
	"stock"	INTEGER NOT NULL DEFAULT 0 CHECK("stock" >= 0),
	
	-- Opcional: stock mínimo para alertar sobre bajo stock
	"stock_minimo" INTEGER DEFAULT 0 CHECK("stock_minimo" >= 0),

	-- 1: activo, 0: inactivo
	"activo" INTEGER NOT NULL DEFAULT 1 CHECK("activo" IN (0, 1)),
	PRIMARY KEY("insumo_id" AUTOINCREMENT)
);


CREATE TABLE "movimientos" (
	"movimiento_id"	INTEGER NOT NULL,
	"insumo_id"	INTEGER NOT NULL,

	-- 1: entrada de stock, 2: salida de stock
	"tipo" INTEGER NOT NULL CHECK("tipo" IN (1, 2)),
	"cantidad" INTEGER NOT NULL CHECK("cantidad" > 0),
	"fecha"	TEXT NOT NULL DEFAULT (datetime('now', 'localtime')),
	"referencia" TEXT,
	PRIMARY KEY("movimiento_id" AUTOINCREMENT),
	FOREIGN KEY("insumo_id") REFERENCES "insumos"("insumo_id")
);