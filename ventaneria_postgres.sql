-- Base de ventanería (datos ficticios) para PostgreSQL
-- 1) Crea la base:  CREATE DATABASE ventaneria;
-- 2) Conéctate a ella y ejecuta este archivo completo.
SET client_encoding = 'UTF8';
BEGIN;

DROP TABLE IF EXISTS inventario;
DROP TABLE IF EXISTS compras;
DROP TABLE IF EXISTS cotizaciones;
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS componentes;
DROP TABLE IF EXISTS proveedores;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS vidrios;
DROP TABLE IF EXISTS sistemas;

CREATE TABLE sistemas (
  id_sistema TEXT PRIMARY KEY,
  nombre_sistema TEXT NOT NULL
);
CREATE TABLE vidrios (
  id_vidrio TEXT PRIMARY KEY,
  nombre_vidrio TEXT NOT NULL,
  precio_lamina INTEGER,
  precio_m2 INTEGER
);
CREATE TABLE clientes (
  id_cliente TEXT PRIMARY KEY,
  nombre_cliente TEXT NOT NULL,
  ciudad TEXT,
  telefono TEXT
);
CREATE TABLE proveedores (
  id_proveedor TEXT PRIMARY KEY,
  nombre_proveedor TEXT NOT NULL,
  ciudad TEXT
);
CREATE TABLE componentes (
  id_componente TEXT PRIMARY KEY,
  id_sistema TEXT REFERENCES sistemas(id_sistema),
  nombre_pieza TEXT,
  costo_tira INTEGER
);
CREATE TABLE ventas (
  id_venta TEXT PRIMARY KEY,
  id_cliente TEXT REFERENCES clientes(id_cliente),
  fecha DATE,
  id_sistema TEXT REFERENCES sistemas(id_sistema),
  id_vidrio TEXT REFERENCES vidrios(id_vidrio),
  ancho_m NUMERIC(6,2),
  alto_m NUMERIC(6,2),
  m2 NUMERIC(6,2),
  costo_fabricacion INTEGER,
  precio_venta INTEGER,
  ciudad TEXT
);
CREATE TABLE cotizaciones (
  id_cotizacion TEXT PRIMARY KEY,
  id_componente TEXT REFERENCES componentes(id_componente),
  id_proveedor TEXT REFERENCES proveedores(id_proveedor),
  fecha DATE,
  precio_cotizado INTEGER
);
CREATE TABLE compras (
  id_compra TEXT PRIMARY KEY,
  id_proveedor TEXT REFERENCES proveedores(id_proveedor),
  id_componente TEXT REFERENCES componentes(id_componente),
  fecha DATE,
  cantidad_tiras INTEGER,
  precio_unitario INTEGER,
  total INTEGER
);
CREATE TABLE inventario (
  id_inventario TEXT PRIMARY KEY,
  tipo TEXT,
  id_referencia TEXT,
  nombre TEXT,
  stock INTEGER,
  unidad TEXT
);

INSERT INTO sistemas VALUES ('5020', 'Sistema 5020');
INSERT INTO sistemas VALUES ('744', 'Sistema 744');
INSERT INTO sistemas VALUES ('8025', 'Sistema 8025');
INSERT INTO sistemas VALUES ('7038', 'Sistema Monumental');
INSERT INTO sistemas VALUES ('3831', 'Sistema Proyectante');
INSERT INTO vidrios VALUES ('v1', 'Vidrio crudo 5 mm', 250000, 35401);
INSERT INTO vidrios VALUES ('v2', 'Vidrio laminado 3+3', 350000, 49561);
INSERT INTO vidrios VALUES ('v3', 'Vidrio laminado 4+4', 650000, 92042);
INSERT INTO vidrios VALUES ('v4', 'Vidrio templado 6 mm', 860000, 121779);
INSERT INTO vidrios VALUES ('v5', 'Vidrio templado 8 mm', 900000, 127443);
INSERT INTO clientes VALUES ('cl01', 'Urbanismo Capital 1', 'Medellín', '3218013380');
INSERT INTO clientes VALUES ('cl02', 'Edificaciones del Pacífico 2', 'Medellín', '3234624119');
INSERT INTO clientes VALUES ('cl03', 'Diseños y Construcciones JM 3', 'Bucaramanga', '3129473905');
INSERT INTO clientes VALUES ('cl04', 'Constructora Altavista 4', 'Cali', '3221053362');
INSERT INTO clientes VALUES ('cl05', 'Constructora Andina 5', 'Cali', '3248183854');
INSERT INTO clientes VALUES ('cl06', 'Grupo Torremolinos 6', 'Bogotá', '3224896553');
INSERT INTO clientes VALUES ('cl07', 'Hábitat Moderno 7', 'Barranquilla', '3108329226');
INSERT INTO clientes VALUES ('cl08', 'Constructora El Roble 8', 'Pereira', '3171571600');
INSERT INTO clientes VALUES ('cl09', 'Constructora San Rafael 9', 'Bucaramanga', '3172942966');
INSERT INTO clientes VALUES ('cl10', 'Obras Civiles ABC 10', 'Bogotá', '3122484177');
INSERT INTO clientes VALUES ('cl11', 'Edificar S.A.S. 11', 'Bogotá', '3173702786');
INSERT INTO clientes VALUES ('cl12', 'Vivienda y Progreso 12', 'Chía', '3157733422');
INSERT INTO clientes VALUES ('cl13', 'Diseños y Construcciones JM 13', 'Bogotá', '3121623098');
INSERT INTO clientes VALUES ('cl14', 'Diseños y Construcciones JM 14', 'Cali', '3114311443');
INSERT INTO clientes VALUES ('cl15', 'Constructora La Sabana 15', 'Barranquilla', '3222189954');
INSERT INTO clientes VALUES ('cl16', 'Edificar S.A.S. 16', 'Cajicá', '3177509717');
INSERT INTO clientes VALUES ('cl17', 'Constructora La Sabana 17', 'Cali', '3243452008');
INSERT INTO clientes VALUES ('cl18', 'Vivienda y Progreso 18', 'Medellín', '3147127383');
INSERT INTO clientes VALUES ('cl19', 'Grupo Estructura 19', 'Bucaramanga', '3166334346');
INSERT INTO clientes VALUES ('cl20', 'Diseños y Construcciones JM 20', 'Medellín', '3141450227');
INSERT INTO clientes VALUES ('cl21', 'Grupo Torremolinos 21', 'Bogotá', '3219321679');
INSERT INTO clientes VALUES ('cl22', 'Constructora Andina 22', 'Bucaramanga', '3119760606');
INSERT INTO clientes VALUES ('cl23', 'Hábitat Moderno 23', 'Cajicá', '3196345911');
INSERT INTO clientes VALUES ('cl24', 'Vivienda y Progreso 24', 'Pereira', '3114031263');
INSERT INTO clientes VALUES ('cl25', 'Urbanismo Capital 25', 'Pereira', '3156576380');
INSERT INTO clientes VALUES ('cl26', 'Obras Civiles ABC 26', 'Manizales', '3196144128');
INSERT INTO clientes VALUES ('cl27', 'Hábitat Moderno 27', 'Bogotá', '3122101322');
INSERT INTO clientes VALUES ('cl28', 'Urbanismo Capital 28', 'Cartagena', '3167289368');
INSERT INTO clientes VALUES ('cl29', 'Urbanismo Capital 29', 'Barranquilla', '3109718494');
INSERT INTO clientes VALUES ('cl30', 'Hábitat Moderno 30', 'Medellín', '3243736132');
INSERT INTO clientes VALUES ('cl31', 'Grupo Constructor Horizonte 31', 'Bogotá', '3246815141');
INSERT INTO clientes VALUES ('cl32', 'Diseños y Construcciones JM 32', 'Bucaramanga', '3165147458');
INSERT INTO clientes VALUES ('cl33', 'Hábitat Moderno 33', 'Bogotá', '3182163250');
INSERT INTO clientes VALUES ('cl34', 'Grupo Estructura 34', 'Medellín', '3229106296');
INSERT INTO clientes VALUES ('cl35', 'Inversiones del Valle 35', 'Cali', '3105328129');
INSERT INTO clientes VALUES ('cl36', 'Edificaciones del Pacífico 36', 'Bogotá', '3165170724');
INSERT INTO clientes VALUES ('cl37', 'Urbanismo Capital 37', 'Medellín', '3116672081');
INSERT INTO clientes VALUES ('cl38', 'Proyectos del Norte 38', 'Bogotá', '3219035836');
INSERT INTO clientes VALUES ('cl39', 'Inversiones del Valle 39', 'Cali', '3129818571');
INSERT INTO clientes VALUES ('cl40', 'Diseños y Construcciones JM 40', 'Bogotá', '3137135843');
INSERT INTO proveedores VALUES ('pro1', 'Aluminios Otto', 'Bogotá');
INSERT INTO proveedores VALUES ('pro2', 'Aluminios de la Sabana', 'Bogotá');
INSERT INTO proveedores VALUES ('pro3', 'Aluminios América', 'Bogotá');
INSERT INTO proveedores VALUES ('pro4', 'Internacional de Aluminios', 'Bogotá');
INSERT INTO proveedores VALUES ('pro5', 'Aluminios del Norte', 'Bogotá');
INSERT INTO proveedores VALUES ('pro6', 'Perfiles y Aluminios JR', 'Bogotá');
INSERT INTO proveedores VALUES ('pro7', 'Aluminios Bogotá S.A.S.', 'Medellín');
INSERT INTO proveedores VALUES ('pro8', 'Distribuidora de Aluminios Andina', 'Cali');
INSERT INTO componentes VALUES ('502001', '5020', 'Cabezal', 48000);
INSERT INTO componentes VALUES ('502002', '5020', 'Sillar', 80500);
INSERT INTO componentes VALUES ('502003', '5020', 'Jamba', 51000);
INSERT INTO componentes VALUES ('502004', '5020', 'Enganche', 42500);
INSERT INTO componentes VALUES ('502005', '5020', 'Traslape', 34500);
INSERT INTO componentes VALUES ('502006', '5020', 'Zocalo', 52000);
INSERT INTO componentes VALUES ('74401', '744', 'Cabezal', 55000);
INSERT INTO componentes VALUES ('74402', '744', 'Sillar', 92500);
INSERT INTO componentes VALUES ('74403', '744', 'Jamba', 58500);
INSERT INTO componentes VALUES ('74404', '744', 'Enganche', 49000);
INSERT INTO componentes VALUES ('74405', '744', 'Traslape', 39500);
INSERT INTO componentes VALUES ('74406', '744', 'Zocalo', 60000);
INSERT INTO componentes VALUES ('802501', '8025', 'Cabezal', 61500);
INSERT INTO componentes VALUES ('802502', '8025', 'Sillar', 103000);
INSERT INTO componentes VALUES ('802503', '8025', 'Jamba', 65500);
INSERT INTO componentes VALUES ('802504', '8025', 'Enganche', 54500);
INSERT INTO componentes VALUES ('802505', '8025', 'Traslape', 44000);
INSERT INTO componentes VALUES ('802506', '8025', 'Zocalo', 66500);
INSERT INTO componentes VALUES ('703801', '7038', 'Cabezal', 147000);
INSERT INTO componentes VALUES ('703802', '7038', 'Sillar', 246500);
INSERT INTO componentes VALUES ('703803', '7038', 'Jamba', 156000);
INSERT INTO componentes VALUES ('703804', '7038', 'Enganche', 130000);
INSERT INTO componentes VALUES ('703805', '7038', 'Traslape', 105500);
INSERT INTO componentes VALUES ('703806', '7038', 'Zocalo', 159000);
INSERT INTO componentes VALUES ('383101', '3831', '1101', 102000);
INSERT INTO componentes VALUES ('383102', '3831', '1103', 117000);
INSERT INTO componentes VALUES ('383103', '3831', '176', 82500);
INSERT INTO componentes VALUES ('383104', '3831', '177', 32000);
INSERT INTO ventas VALUES ('vt001', 'cl39', '2024-04-27', '3831', 'v4', 2.08, 2.33, 4.85, 733838, 990681, 'Cali');
INSERT INTO ventas VALUES ('vt002', 'cl09', '2024-09-18', '7038', 'v3', 2.49, 0.82, 2.04, 272454, 367813, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt003', 'cl09', '2024-11-23', '5020', 'v2', 2.11, 1.96, 4.14, 261360, 352836, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt004', 'cl38', '2024-11-05', '3831', 'v3', 2.30, 2.15, 4.94, 600555, 810749, 'Bogotá');
INSERT INTO ventas VALUES ('vt005', 'cl09', '2024-01-10', '744', 'v2', 1.01, 0.97, 0.98, 63855, 86204, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt006', 'cl29', '2024-02-18', '744', 'v1', 2.71, 1.98, 5.37, 273860, 369711, 'Barranquilla');
INSERT INTO ventas VALUES ('vt007', 'cl20', '2024-03-04', '3831', 'v4', 1.89, 1.20, 2.27, 343466, 463679, 'Medellín');
INSERT INTO ventas VALUES ('vt008', 'cl12', '2024-10-15', '744', 'v4', 1.24, 2.14, 2.65, 364047, 491463, 'Chía');
INSERT INTO ventas VALUES ('vt009', 'cl03', '2024-05-30', '5020', 'v1', 1.65, 2.36, 3.89, 190495, 257168, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt010', 'cl37', '2024-04-30', '744', 'v2', 1.36, 2.05, 2.79, 181791, 245418, 'Medellín');
INSERT INTO ventas VALUES ('vt011', 'cl03', '2024-04-21', '8025', 'v4', 1.14, 2.11, 2.41, 335361, 452737, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt012', 'cl33', '2024-07-14', '3831', 'v5', 1.02, 1.88, 1.92, 301384, 406868, 'Bogotá');
INSERT INTO ventas VALUES ('vt013', 'cl39', '2024-07-20', '3831', 'v5', 1.48, 2.06, 3.05, 478761, 646327, 'Cali');
INSERT INTO ventas VALUES ('vt014', 'cl36', '2024-03-16', '8025', 'v1', 2.16, 1.39, 3.00, 158328, 213743, 'Bogotá');
INSERT INTO ventas VALUES ('vt015', 'cl23', '2024-11-29', '5020', 'v2', 2.25, 1.56, 3.51, 221588, 299144, 'Cajicá');
INSERT INTO ventas VALUES ('vt016', 'cl05', '2024-06-20', '5020', 'v4', 2.59, 2.17, 5.62, 760658, 1026888, 'Cali');
INSERT INTO ventas VALUES ('vt017', 'cl33', '2024-07-17', '5020', 'v4', 2.22, 1.60, 3.55, 480487, 648657, 'Bogotá');
INSERT INTO ventas VALUES ('vt018', 'cl33', '2024-09-09', '3831', 'v4', 0.95, 0.84, 0.80, 121045, 163411, 'Bogotá');
INSERT INTO ventas VALUES ('vt019', 'cl28', '2024-06-02', '5020', 'v1', 1.41, 1.86, 2.62, 128303, 173209, 'Cartagena');
INSERT INTO ventas VALUES ('vt020', 'cl28', '2024-03-28', '3831', 'v2', 1.68, 1.39, 2.34, 185068, 249842, 'Cartagena');
INSERT INTO ventas VALUES ('vt021', 'cl06', '2024-08-19', '5020', 'v2', 1.18, 1.47, 1.73, 109216, 147442, 'Bogotá');
INSERT INTO ventas VALUES ('vt022', 'cl14', '2024-09-24', '3831', 'v5', 2.27, 2.35, 5.33, 836654, 1129483, 'Cali');
INSERT INTO ventas VALUES ('vt023', 'cl17', '2024-08-22', '8025', 'v4', 2.82, 1.49, 4.20, 584447, 789003, 'Cali');
INSERT INTO ventas VALUES ('vt024', 'cl25', '2024-05-30', '5020', 'v1', 1.49, 1.36, 2.03, 99410, 134204, 'Pereira');
INSERT INTO ventas VALUES ('vt025', 'cl10', '2024-08-25', '5020', 'v4', 1.19, 1.74, 2.07, 280171, 378231, 'Bogotá');
INSERT INTO ventas VALUES ('vt026', 'cl25', '2024-06-14', '3831', 'v1', 2.98, 1.10, 3.28, 212966, 287504, 'Pereira');
INSERT INTO ventas VALUES ('vt027', 'cl14', '2024-04-09', '3831', 'v3', 2.21, 2.03, 4.49, 545848, 736895, 'Cali');
INSERT INTO ventas VALUES ('vt028', 'cl06', '2024-02-27', '5020', 'v2', 1.93, 2.50, 4.83, 304920, 411642, 'Bogotá');
INSERT INTO ventas VALUES ('vt029', 'cl33', '2024-05-24', '8025', 'v2', 2.12, 1.30, 2.76, 184743, 249403, 'Bogotá');
INSERT INTO ventas VALUES ('vt030', 'cl11', '2024-09-12', '3831', 'v4', 1.68, 1.63, 2.74, 414581, 559684, 'Bogotá');
INSERT INTO ventas VALUES ('vt031', 'cl18', '2024-03-22', '744', 'v4', 2.17, 0.98, 2.13, 292611, 395025, 'Medellín');
INSERT INTO ventas VALUES ('vt032', 'cl03', '2024-01-16', '3831', 'v3', 0.84, 1.70, 1.43, 173845, 234691, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt033', 'cl26', '2024-07-26', '3831', 'v4', 1.33, 0.81, 1.08, 163411, 220605, 'Manizales');
INSERT INTO ventas VALUES ('vt034', 'cl10', '2024-01-01', '5020', 'v2', 1.22, 1.47, 1.79, 113003, 152554, 'Bogotá');
INSERT INTO ventas VALUES ('vt035', 'cl24', '2024-06-14', '744', 'v2', 2.06, 2.44, 5.03, 327746, 442457, 'Pereira');
INSERT INTO ventas VALUES ('vt036', 'cl34', '2024-07-29', '5020', 'v2', 1.21, 1.53, 1.85, 116791, 157668, 'Medellín');
INSERT INTO ventas VALUES ('vt037', 'cl16', '2024-12-20', '8025', 'v5', 2.57, 2.32, 5.96, 863115, 1165205, 'Cajicá');
INSERT INTO ventas VALUES ('vt038', 'cl30', '2024-12-11', '5020', 'v4', 2.08, 0.94, 1.96, 265283, 358132, 'Medellín');
INSERT INTO ventas VALUES ('vt039', 'cl13', '2024-07-23', '744', 'v1', 1.89, 1.75, 3.31, 168804, 227885, 'Bogotá');
INSERT INTO ventas VALUES ('vt040', 'cl40', '2024-02-27', '3831', 'v4', 2.29, 2.02, 4.63, 700550, 945743, 'Bogotá');
INSERT INTO ventas VALUES ('vt041', 'cl18', '2024-01-04', '744', 'v3', 1.43, 1.95, 2.79, 300313, 405423, 'Medellín');
INSERT INTO ventas VALUES ('vt042', 'cl05', '2024-03-13', '5020', 'v1', 1.93, 2.02, 3.90, 190985, 257830, 'Cali');
INSERT INTO ventas VALUES ('vt043', 'cl24', '2024-07-08', '7038', 'v4', 0.93, 0.87, 0.81, 132267, 178560, 'Pereira');
INSERT INTO ventas VALUES ('vt044', 'cl18', '2024-05-15', '3831', 'v2', 0.87, 1.22, 1.06, 83834, 113176, 'Medellín');
INSERT INTO ventas VALUES ('vt045', 'cl35', '2024-07-20', '7038', 'v5', 1.24, 1.15, 1.43, 241608, 326171, 'Cali');
INSERT INTO ventas VALUES ('vt046', 'cl28', '2024-01-16', '5020', 'v2', 2.62, 1.18, 3.09, 195073, 263349, 'Cartagena');
INSERT INTO ventas VALUES ('vt047', 'cl23', '2024-03-01', '744', 'v1', 2.36, 1.69, 3.99, 203483, 274702, 'Cajicá');
INSERT INTO ventas VALUES ('vt048', 'cl29', '2024-10-24', '5020', 'v2', 2.29, 1.19, 2.73, 172346, 232667, 'Barranquilla');
INSERT INTO ventas VALUES ('vt049', 'cl40', '2024-12-23', '5020', 'v2', 1.66, 2.50, 4.15, 261991, 353688, 'Bogotá');
INSERT INTO ventas VALUES ('vt050', 'cl24', '2024-01-10', '5020', 'v2', 1.18, 1.28, 1.51, 95327, 128691, 'Pereira');
INSERT INTO ventas VALUES ('vt051', 'cl25', '2024-12-02', '744', 'v2', 2.85, 1.77, 5.04, 328397, 443336, 'Pereira');
INSERT INTO ventas VALUES ('vt052', 'cl27', '2024-10-24', '8025', 'v2', 3.00, 1.80, 5.40, 361454, 487963, 'Bogotá');
INSERT INTO ventas VALUES ('vt053', 'cl29', '2024-05-15', '3831', 'v1', 1.33, 1.88, 2.50, 162322, 219135, 'Barranquilla');
INSERT INTO ventas VALUES ('vt054', 'cl35', '2024-06-11', '3831', 'v5', 1.09, 0.85, 0.93, 145983, 197077, 'Cali');
INSERT INTO ventas VALUES ('vt055', 'cl38', '2024-03-22', '5020', 'v4', 2.43, 2.14, 5.20, 703812, 950146, 'Bogotá');
INSERT INTO ventas VALUES ('vt056', 'cl35', '2024-09-09', '3831', 'v5', 1.45, 1.09, 1.58, 248014, 334819, 'Cali');
INSERT INTO ventas VALUES ('vt057', 'cl28', '2024-04-06', '3831', 'v4', 2.45, 1.97, 4.83, 730812, 986596, 'Cartagena');
INSERT INTO ventas VALUES ('vt058', 'cl12', '2024-01-16', '3831', 'v4', 1.29, 1.66, 2.14, 323797, 437126, 'Chía');
INSERT INTO ventas VALUES ('vt059', 'cl35', '2024-08-13', '3831', 'v2', 0.88, 2.28, 2.01, 158968, 214607, 'Cali');
INSERT INTO ventas VALUES ('vt060', 'cl29', '2024-05-24', '7038', 'v3', 2.41, 2.59, 6.24, 833389, 1125075, 'Barranquilla');
INSERT INTO ventas VALUES ('vt061', 'cl10', '2024-08-10', '3831', 'v1', 0.81, 2.00, 1.62, 105185, 142000, 'Bogotá');
INSERT INTO ventas VALUES ('vt062', 'cl19', '2024-07-29', '3831', 'v2', 1.87, 2.37, 4.43, 350363, 472990, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt063', 'cl31', '2024-07-08', '5020', 'v1', 1.61, 2.29, 3.69, 180701, 243946, 'Bogotá');
INSERT INTO ventas VALUES ('vt064', 'cl22', '2024-08-16', '3831', 'v3', 1.66, 1.93, 3.20, 389023, 525181, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt065', 'cl05', '2024-10-27', '7038', 'v2', 1.62, 1.25, 2.03, 184882, 249591, 'Cali');
INSERT INTO ventas VALUES ('vt066', 'cl30', '2024-11-20', '5020', 'v1', 2.11, 1.40, 2.95, 144463, 195025, 'Medellín');
INSERT INTO ventas VALUES ('vt067', 'cl05', '2024-11-14', '7038', 'v3', 2.19, 1.06, 2.32, 309850, 418298, 'Cali');
INSERT INTO ventas VALUES ('vt068', 'cl17', '2024-07-14', '5020', 'v4', 2.16, 1.96, 4.23, 572524, 772907, 'Cali');
INSERT INTO ventas VALUES ('vt069', 'cl14', '2024-01-13', '744', 'v4', 2.50, 1.69, 4.22, 579728, 782633, 'Cali');
INSERT INTO ventas VALUES ('vt070', 'cl22', '2024-01-22', '3831', 'v1', 1.23, 1.05, 1.29, 83758, 113073, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt071', 'cl17', '2024-09-06', '3831', 'v1', 1.07, 2.39, 2.56, 166218, 224394, 'Cali');
INSERT INTO ventas VALUES ('vt072', 'cl33', '2024-07-05', '5020', 'v4', 1.31, 2.07, 2.71, 366794, 495172, 'Bogotá');
INSERT INTO ventas VALUES ('vt073', 'cl33', '2024-05-18', '3831', 'v4', 2.20, 1.94, 4.27, 646080, 872208, 'Bogotá');
INSERT INTO ventas VALUES ('vt074', 'cl10', '2024-06-23', '3831', 'v4', 2.46, 1.94, 4.77, 721733, 974340, 'Bogotá');
INSERT INTO ventas VALUES ('vt075', 'cl33', '2024-09-03', '8025', 'v4', 2.54, 0.84, 2.13, 296398, 400137, 'Bogotá');
INSERT INTO ventas VALUES ('vt076', 'cl30', '2024-05-12', '8025', 'v5', 2.78, 2.15, 5.98, 866012, 1169116, 'Medellín');
INSERT INTO ventas VALUES ('vt077', 'cl32', '2024-09-21', '744', 'v2', 0.83, 1.29, 1.07, 69719, 94121, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt078', 'cl22', '2024-03-16', '7038', 'v3', 2.92, 1.62, 4.73, 631719, 852821, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt079', 'cl10', '2024-07-29', '5020', 'v4', 1.15, 1.08, 1.24, 167832, 226573, 'Bogotá');
INSERT INTO ventas VALUES ('vt080', 'cl08', '2024-02-15', '744', 'v5', 2.22, 1.93, 4.28, 612212, 826486, 'Pereira');
INSERT INTO ventas VALUES ('vt081', 'cl08', '2024-04-03', '8025', 'v2', 1.99, 0.95, 1.89, 126509, 170787, 'Pereira');
INSERT INTO ventas VALUES ('vt082', 'cl15', '2024-11-08', '5020', 'v1', 1.25, 1.84, 2.30, 112632, 152053, 'Barranquilla');
INSERT INTO ventas VALUES ('vt083', 'cl34', '2024-12-14', '5020', 'v2', 1.47, 1.37, 2.01, 126892, 171304, 'Medellín');
INSERT INTO ventas VALUES ('vt084', 'cl23', '2024-06-02', '3831', 'v1', 2.07, 0.88, 1.82, 118170, 159530, 'Cajicá');
INSERT INTO ventas VALUES ('vt085', 'cl38', '2024-10-24', '3831', 'v2', 0.88, 1.95, 1.72, 136033, 183645, 'Bogotá');
INSERT INTO ventas VALUES ('vt086', 'cl17', '2024-05-09', '3831', 'v3', 1.97, 1.10, 2.17, 263806, 356138, 'Cali');
INSERT INTO ventas VALUES ('vt087', 'cl24', '2024-01-19', '3831', 'v3', 1.66, 2.24, 3.72, 452240, 610524, 'Pereira');
INSERT INTO ventas VALUES ('vt088', 'cl08', '2024-02-21', '7038', 'v2', 1.87, 2.28, 4.26, 387979, 523772, 'Pereira');
INSERT INTO ventas VALUES ('vt089', 'cl10', '2024-09-15', '7038', 'v4', 1.66, 1.29, 2.14, 349447, 471753, 'Bogotá');
INSERT INTO ventas VALUES ('vt090', 'cl29', '2024-06-11', '8025', 'v1', 1.62, 2.36, 3.82, 201604, 272165, 'Barranquilla');
INSERT INTO ventas VALUES ('vt091', 'cl33', '2024-12-05', '5020', 'v4', 2.94, 1.19, 3.50, 473720, 639522, 'Bogotá');
INSERT INTO ventas VALUES ('vt092', 'cl24', '2024-05-06', '8025', 'v1', 1.89, 1.35, 2.55, 134579, 181682, 'Pereira');
INSERT INTO ventas VALUES ('vt093', 'cl28', '2024-01-13', '744', 'v1', 1.74, 1.16, 2.02, 103016, 139072, 'Cartagena');
INSERT INTO ventas VALUES ('vt094', 'cl14', '2024-09-12', '8025', 'v2', 2.71, 1.41, 3.82, 255696, 345190, 'Cali');
INSERT INTO ventas VALUES ('vt095', 'cl15', '2024-05-24', '3831', 'v2', 2.42, 1.75, 4.23, 334546, 451637, 'Barranquilla');
INSERT INTO ventas VALUES ('vt096', 'cl13', '2024-05-06', '7038', 'v3', 2.32, 1.66, 3.85, 514190, 694156, 'Bogotá');
INSERT INTO ventas VALUES ('vt097', 'cl24', '2024-09-15', '744', 'v3', 2.29, 2.19, 5.02, 540349, 729471, 'Pereira');
INSERT INTO ventas VALUES ('vt098', 'cl06', '2024-08-01', '5020', 'v1', 2.38, 1.35, 3.21, 157195, 212213, 'Bogotá');
INSERT INTO ventas VALUES ('vt099', 'cl25', '2024-12-17', '744', 'v4', 0.86, 1.84, 1.58, 217054, 293023, 'Pereira');
INSERT INTO ventas VALUES ('vt100', 'cl18', '2024-02-15', '8025', 'v5', 2.49, 1.21, 3.01, 435902, 588468, 'Medellín');
INSERT INTO ventas VALUES ('vt101', 'cl02', '2024-09-24', '8025', 'v4', 2.95, 1.70, 5.02, 698553, 943047, 'Medellín');
INSERT INTO ventas VALUES ('vt102', 'cl33', '2024-09-09', '8025', 'v2', 2.24, 1.58, 3.54, 236953, 319887, 'Bogotá');
INSERT INTO ventas VALUES ('vt103', 'cl19', '2024-01-01', '744', 'v5', 1.65, 1.05, 1.73, 247460, 334071, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt104', 'cl06', '2024-01-28', '744', 'v4', 1.04, 1.65, 1.72, 236287, 318987, 'Bogotá');
INSERT INTO ventas VALUES ('vt105', 'cl21', '2024-06-20', '5020', 'v1', 1.92, 1.33, 2.55, 124875, 168581, 'Bogotá');
INSERT INTO ventas VALUES ('vt106', 'cl19', '2024-04-15', '3831', 'v4', 2.89, 1.80, 5.20, 786795, 1062173, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt107', 'cl23', '2024-12-02', '5020', 'v4', 1.70, 2.23, 3.79, 512971, 692511, 'Cajicá');
INSERT INTO ventas VALUES ('vt108', 'cl17', '2024-05-12', '3831', 'v3', 2.74, 1.28, 3.51, 426710, 576058, 'Cali');
INSERT INTO ventas VALUES ('vt109', 'cl09', '2024-02-03', '3831', 'v3', 1.25, 1.09, 1.36, 165335, 223202, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt110', 'cl18', '2024-10-30', '744', 'v1', 2.93, 0.88, 2.58, 131575, 177626, 'Medellín');
INSERT INTO ventas VALUES ('vt111', 'cl23', '2024-03-07', '8025', 'v5', 0.86, 2.25, 1.94, 280947, 379278, 'Cajicá');
INSERT INTO ventas VALUES ('vt112', 'cl21', '2024-03-04', '8025', 'v2', 2.66, 1.92, 5.11, 342043, 461758, 'Bogotá');
INSERT INTO ventas VALUES ('vt113', 'cl39', '2024-06-05', '8025', 'v1', 1.18, 2.12, 2.50, 131940, 178119, 'Cali');
INSERT INTO ventas VALUES ('vt114', 'cl17', '2024-10-30', '3831', 'v2', 2.40, 1.49, 3.58, 283138, 382236, 'Cali');
INSERT INTO ventas VALUES ('vt115', 'cl19', '2024-11-11', '5020', 'v1', 1.46, 1.21, 1.77, 86678, 117015, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt116', 'cl28', '2024-06-26', '8025', 'v1', 2.16, 2.42, 5.23, 276018, 372624, 'Cartagena');
INSERT INTO ventas VALUES ('vt117', 'cl30', '2024-01-19', '744', 'v2', 2.38, 1.59, 3.78, 246298, 332502, 'Medellín');
INSERT INTO ventas VALUES ('vt118', 'cl25', '2024-12-11', '3831', 'v1', 2.78, 1.80, 5.00, 324644, 438269, 'Pereira');
INSERT INTO ventas VALUES ('vt119', 'cl11', '2024-01-10', '5020', 'v4', 2.57, 2.10, 5.40, 730882, 986691, 'Bogotá');
INSERT INTO ventas VALUES ('vt120', 'cl20', '2024-12-29', '744', 'v1', 2.19, 0.91, 1.99, 101486, 137006, 'Medellín');
INSERT INTO ventas VALUES ('vt121', 'cl29', '2024-11-26', '5020', 'v4', 1.70, 2.57, 4.37, 591473, 798489, 'Barranquilla');
INSERT INTO ventas VALUES ('vt122', 'cl26', '2024-04-24', '3831', 'v4', 2.45, 1.14, 2.79, 422146, 569897, 'Manizales');
INSERT INTO ventas VALUES ('vt123', 'cl15', '2024-12-17', '7038', 'v2', 2.84, 1.06, 3.01, 274135, 370082, 'Barranquilla');
INSERT INTO ventas VALUES ('vt124', 'cl27', '2024-07-23', '3831', 'v5', 1.38, 1.43, 1.97, 309232, 417463, 'Bogotá');
INSERT INTO ventas VALUES ('vt125', 'cl08', '2024-09-03', '3831', 'v5', 1.92, 2.44, 4.68, 734623, 991741, 'Pereira');
INSERT INTO ventas VALUES ('vt126', 'cl13', '2024-11-17', '8025', 'v4', 1.55, 1.32, 2.05, 285266, 385109, 'Bogotá');
INSERT INTO ventas VALUES ('vt127', 'cl16', '2024-04-30', '3831', 'v3', 2.50, 2.03, 5.07, 616359, 832085, 'Cajicá');
INSERT INTO ventas VALUES ('vt128', 'cl21', '2024-12-08', '3831', 'v5', 1.72, 1.21, 2.08, 326499, 440774, 'Bogotá');
INSERT INTO ventas VALUES ('vt129', 'cl17', '2024-12-11', '8025', 'v2', 2.95, 1.75, 5.16, 345390, 466277, 'Cali');
INSERT INTO ventas VALUES ('vt130', 'cl11', '2024-07-02', '5020', 'v4', 1.21, 2.30, 2.78, 376269, 507963, 'Bogotá');
INSERT INTO ventas VALUES ('vt131', 'cl28', '2024-08-19', '7038', 'v3', 1.90, 0.96, 1.82, 243072, 328147, 'Cartagena');
INSERT INTO ventas VALUES ('vt132', 'cl08', '2024-09-24', '7038', 'v2', 1.25, 1.77, 2.21, 201276, 271723, 'Pereira');
INSERT INTO ventas VALUES ('vt133', 'cl01', '2024-11-20', '8025', 'v4', 2.34, 2.59, 6.06, 843273, 1138419, 'Medellín');
INSERT INTO ventas VALUES ('vt134', 'cl26', '2024-04-21', '7038', 'v3', 1.75, 0.83, 1.45, 193656, 261436, 'Manizales');
INSERT INTO ventas VALUES ('vt135', 'cl25', '2024-04-09', '3831', 'v2', 2.76, 1.98, 5.46, 431825, 582964, 'Pereira');
INSERT INTO ventas VALUES ('vt136', 'cl26', '2024-01-22', '3831', 'v3', 2.09, 2.41, 5.04, 612712, 827161, 'Manizales');
INSERT INTO ventas VALUES ('vt137', 'cl24', '2024-07-14', '7038', 'v4', 2.91, 1.75, 5.09, 831161, 1122067, 'Pereira');
INSERT INTO ventas VALUES ('vt138', 'cl04', '2024-03-10', '7038', 'v3', 2.90, 1.22, 3.54, 472788, 638264, 'Cali');
INSERT INTO ventas VALUES ('vt139', 'cl07', '2024-04-30', '3831', 'v2', 1.18, 1.85, 2.18, 172414, 232759, 'Barranquilla');
INSERT INTO ventas VALUES ('vt140', 'cl39', '2024-07-02', '5020', 'v1', 2.90, 2.33, 6.76, 331040, 446904, 'Cali');
INSERT INTO ventas VALUES ('vt141', 'cl37', '2024-04-24', '744', 'v2', 2.91, 1.48, 4.31, 280832, 379123, 'Medellín');
INSERT INTO ventas VALUES ('vt142', 'cl30', '2024-05-24', '5020', 'v1', 1.12, 2.49, 2.79, 136628, 184448, 'Medellín');
INSERT INTO ventas VALUES ('vt143', 'cl29', '2024-02-15', '744', 'v4', 2.57, 1.49, 3.83, 526151, 710304, 'Barranquilla');
INSERT INTO ventas VALUES ('vt144', 'cl14', '2024-02-12', '744', 'v1', 1.05, 1.41, 1.48, 75477, 101894, 'Cali');
INSERT INTO ventas VALUES ('vt145', 'cl25', '2024-04-12', '3831', 'v5', 1.68, 2.11, 3.54, 555677, 750164, 'Pereira');
INSERT INTO ventas VALUES ('vt146', 'cl06', '2024-07-20', '3831', 'v1', 2.45, 2.56, 6.27, 407103, 549589, 'Bogotá');
INSERT INTO ventas VALUES ('vt147', 'cl37', '2024-04-30', '7038', 'v3', 1.59, 1.70, 2.70, 360601, 486811, 'Medellín');
INSERT INTO ventas VALUES ('vt148', 'cl07', '2024-07-02', '3831', 'v4', 1.71, 1.61, 2.75, 416094, 561727, 'Barranquilla');
INSERT INTO ventas VALUES ('vt149', 'cl19', '2024-10-21', '5020', 'v2', 1.34, 2.44, 3.27, 206437, 278690, 'Bucaramanga');
INSERT INTO ventas VALUES ('vt150', 'cl37', '2024-10-30', '7038', 'v3', 1.84, 1.29, 2.37, 316527, 427311, 'Medellín');
INSERT INTO cotizaciones VALUES ('cot001', '502001', 'pro7', '2024-05-09', 46658);
INSERT INTO cotizaciones VALUES ('cot002', '502001', 'pro2', '2024-12-02', 56456);
INSERT INTO cotizaciones VALUES ('cot003', '502001', 'pro6', '2024-03-13', 56727);
INSERT INTO cotizaciones VALUES ('cot004', '502001', 'pro4', '2024-11-17', 45371);
INSERT INTO cotizaciones VALUES ('cot005', '502002', 'pro5', '2024-08-28', 66852);
INSERT INTO cotizaciones VALUES ('cot006', '502002', 'pro6', '2024-04-15', 68915);
INSERT INTO cotizaciones VALUES ('cot007', '502002', 'pro4', '2024-02-15', 68255);
INSERT INTO cotizaciones VALUES ('cot008', '502003', 'pro8', '2024-03-28', 48541);
INSERT INTO cotizaciones VALUES ('cot009', '502003', 'pro3', '2024-01-28', 52550);
INSERT INTO cotizaciones VALUES ('cot010', '502003', 'pro4', '2024-02-21', 57782);
INSERT INTO cotizaciones VALUES ('cot011', '502004', 'pro2', '2024-06-02', 41171);
INSERT INTO cotizaciones VALUES ('cot012', '502004', 'pro8', '2024-12-29', 43858);
INSERT INTO cotizaciones VALUES ('cot013', '502005', 'pro7', '2024-02-24', 38672);
INSERT INTO cotizaciones VALUES ('cot014', '502005', 'pro4', '2024-08-25', 29489);
INSERT INTO cotizaciones VALUES ('cot015', '502005', 'pro1', '2024-09-30', 33798);
INSERT INTO cotizaciones VALUES ('cot016', '502005', 'pro5', '2024-07-08', 41580);
INSERT INTO cotizaciones VALUES ('cot017', '502006', 'pro7', '2024-04-15', 47362);
INSERT INTO cotizaciones VALUES ('cot018', '502006', 'pro8', '2024-01-07', 59650);
INSERT INTO cotizaciones VALUES ('cot019', '74401', 'pro4', '2024-05-30', 52446);
INSERT INTO cotizaciones VALUES ('cot020', '74401', 'pro1', '2024-10-09', 58253);
INSERT INTO cotizaciones VALUES ('cot021', '74402', 'pro2', '2024-02-03', 86256);
INSERT INTO cotizaciones VALUES ('cot022', '74402', 'pro4', '2024-12-17', 106417);
INSERT INTO cotizaciones VALUES ('cot023', '74403', 'pro1', '2024-11-02', 69447);
INSERT INTO cotizaciones VALUES ('cot024', '74403', 'pro6', '2024-05-12', 56928);
INSERT INTO cotizaciones VALUES ('cot025', '74403', 'pro2', '2024-07-02', 49412);
INSERT INTO cotizaciones VALUES ('cot026', '74404', 'pro5', '2024-01-13', 57713);
INSERT INTO cotizaciones VALUES ('cot027', '74404', 'pro1', '2024-07-29', 59167);
INSERT INTO cotizaciones VALUES ('cot028', '74404', 'pro7', '2024-05-27', 58830);
INSERT INTO cotizaciones VALUES ('cot029', '74404', 'pro8', '2024-09-27', 46355);
INSERT INTO cotizaciones VALUES ('cot030', '74405', 'pro2', '2024-09-18', 45266);
INSERT INTO cotizaciones VALUES ('cot031', '74405', 'pro5', '2024-10-12', 33185);
INSERT INTO cotizaciones VALUES ('cot032', '74405', 'pro3', '2024-03-10', 37406);
INSERT INTO cotizaciones VALUES ('cot033', '74406', 'pro1', '2024-11-11', 62859);
INSERT INTO cotizaciones VALUES ('cot034', '74406', 'pro2', '2024-11-20', 55530);
INSERT INTO cotizaciones VALUES ('cot035', '74406', 'pro5', '2024-08-22', 53079);
INSERT INTO cotizaciones VALUES ('cot036', '74406', 'pro7', '2024-10-30', 61748);
INSERT INTO cotizaciones VALUES ('cot037', '802501', 'pro2', '2024-08-31', 61070);
INSERT INTO cotizaciones VALUES ('cot038', '802501', 'pro3', '2024-10-30', 69663);
INSERT INTO cotizaciones VALUES ('cot039', '802502', 'pro6', '2024-04-06', 116758);
INSERT INTO cotizaciones VALUES ('cot040', '802502', 'pro4', '2024-08-31', 87367);
INSERT INTO cotizaciones VALUES ('cot041', '802502', 'pro7', '2024-05-09', 114900);
INSERT INTO cotizaciones VALUES ('cot042', '802502', 'pro8', '2024-09-12', 94504);
INSERT INTO cotizaciones VALUES ('cot043', '802503', 'pro4', '2024-09-27', 74612);
INSERT INTO cotizaciones VALUES ('cot044', '802503', 'pro1', '2024-08-31', 70682);
INSERT INTO cotizaciones VALUES ('cot045', '802503', 'pro2', '2024-08-10', 64059);
INSERT INTO cotizaciones VALUES ('cot046', '802504', 'pro1', '2024-04-09', 45018);
INSERT INTO cotizaciones VALUES ('cot047', '802504', 'pro5', '2024-01-28', 65179);
INSERT INTO cotizaciones VALUES ('cot048', '802505', 'pro3', '2024-02-21', 50682);
INSERT INTO cotizaciones VALUES ('cot049', '802505', 'pro8', '2024-09-09', 47408);
INSERT INTO cotizaciones VALUES ('cot050', '802506', 'pro4', '2024-05-18', 59910);
INSERT INTO cotizaciones VALUES ('cot051', '802506', 'pro8', '2024-04-30', 77229);
INSERT INTO cotizaciones VALUES ('cot052', '802506', 'pro6', '2024-02-24', 55883);
INSERT INTO cotizaciones VALUES ('cot053', '802506', 'pro2', '2024-05-12', 57996);
INSERT INTO cotizaciones VALUES ('cot054', '703801', 'pro7', '2024-05-27', 138106);
INSERT INTO cotizaciones VALUES ('cot055', '703801', 'pro6', '2024-11-29', 142330);
INSERT INTO cotizaciones VALUES ('cot056', '703801', 'pro3', '2024-03-10', 168722);
INSERT INTO cotizaciones VALUES ('cot057', '703802', 'pro1', '2024-04-09', 226358);
INSERT INTO cotizaciones VALUES ('cot058', '703802', 'pro7', '2024-08-07', 264835);
INSERT INTO cotizaciones VALUES ('cot059', '703802', 'pro3', '2024-03-25', 284832);
INSERT INTO cotizaciones VALUES ('cot060', '703803', 'pro6', '2024-08-19', 128478);
INSERT INTO cotizaciones VALUES ('cot061', '703803', 'pro3', '2024-01-13', 130938);
INSERT INTO cotizaciones VALUES ('cot062', '703803', 'pro2', '2024-03-01', 177815);
INSERT INTO cotizaciones VALUES ('cot063', '703803', 'pro5', '2024-06-11', 158709);
INSERT INTO cotizaciones VALUES ('cot064', '703804', 'pro3', '2024-09-18', 129291);
INSERT INTO cotizaciones VALUES ('cot065', '703804', 'pro7', '2024-02-24', 140172);
INSERT INTO cotizaciones VALUES ('cot066', '703804', 'pro5', '2024-07-17', 134176);
INSERT INTO cotizaciones VALUES ('cot067', '703805', 'pro1', '2024-07-11', 126410);
INSERT INTO cotizaciones VALUES ('cot068', '703805', 'pro3', '2024-04-09', 104500);
INSERT INTO cotizaciones VALUES ('cot069', '703805', 'pro4', '2024-02-15', 104518);
INSERT INTO cotizaciones VALUES ('cot070', '703805', 'pro8', '2024-01-07', 98511);
INSERT INTO cotizaciones VALUES ('cot071', '703806', 'pro4', '2024-03-10', 182705);
INSERT INTO cotizaciones VALUES ('cot072', '703806', 'pro3', '2024-05-06', 134636);
INSERT INTO cotizaciones VALUES ('cot073', '703806', 'pro8', '2024-08-31', 159762);
INSERT INTO cotizaciones VALUES ('cot074', '383101', 'pro8', '2024-05-15', 118735);
INSERT INTO cotizaciones VALUES ('cot075', '383101', 'pro2', '2024-07-02', 111997);
INSERT INTO cotizaciones VALUES ('cot076', '383101', 'pro6', '2024-09-06', 92711);
INSERT INTO cotizaciones VALUES ('cot077', '383102', 'pro3', '2024-08-22', 118887);
INSERT INTO cotizaciones VALUES ('cot078', '383102', 'pro5', '2024-03-04', 99657);
INSERT INTO cotizaciones VALUES ('cot079', '383102', 'pro2', '2024-12-05', 99513);
INSERT INTO cotizaciones VALUES ('cot080', '383102', 'pro7', '2024-06-20', 102975);
INSERT INTO cotizaciones VALUES ('cot081', '383103', 'pro5', '2024-01-31', 100012);
INSERT INTO cotizaciones VALUES ('cot082', '383103', 'pro8', '2024-04-27', 74189);
INSERT INTO cotizaciones VALUES ('cot083', '383103', 'pro4', '2024-11-08', 86497);
INSERT INTO cotizaciones VALUES ('cot084', '383103', 'pro6', '2024-01-22', 75049);
INSERT INTO cotizaciones VALUES ('cot085', '383104', 'pro6', '2024-05-03', 33110);
INSERT INTO cotizaciones VALUES ('cot086', '383104', 'pro3', '2024-01-07', 33923);
INSERT INTO cotizaciones VALUES ('cot087', '383104', 'pro8', '2024-10-15', 28460);
INSERT INTO compras VALUES ('cp001', 'pro4', '502001', '2024-04-24', 29, 45371, 1315759);
INSERT INTO compras VALUES ('cp002', 'pro4', '502001', '2024-02-12', 33, 45371, 1497243);
INSERT INTO compras VALUES ('cp003', 'pro5', '502002', '2024-01-10', 9, 66852, 601668);
INSERT INTO compras VALUES ('cp004', 'pro5', '502002', '2024-03-31', 18, 66852, 1203336);
INSERT INTO compras VALUES ('cp005', 'pro5', '502002', '2024-01-28', 32, 66852, 2139264);
INSERT INTO compras VALUES ('cp006', 'pro8', '502003', '2024-08-25', 15, 48541, 728115);
INSERT INTO compras VALUES ('cp007', 'pro8', '502003', '2024-01-28', 18, 48541, 873738);
INSERT INTO compras VALUES ('cp008', 'pro8', '502003', '2024-01-07', 33, 48541, 1601853);
INSERT INTO compras VALUES ('cp009', 'pro8', '502003', '2024-10-27', 10, 48541, 485410);
INSERT INTO compras VALUES ('cp010', 'pro8', '502003', '2024-06-05', 36, 48541, 1747476);
INSERT INTO compras VALUES ('cp011', 'pro2', '502004', '2024-07-02', 13, 41171, 535223);
INSERT INTO compras VALUES ('cp012', 'pro2', '502004', '2024-12-11', 32, 41171, 1317472);
INSERT INTO compras VALUES ('cp013', 'pro4', '502005', '2024-10-24', 13, 29489, 383357);
INSERT INTO compras VALUES ('cp014', 'pro4', '502005', '2024-01-22', 5, 29489, 147445);
INSERT INTO compras VALUES ('cp015', 'pro4', '502005', '2024-02-18', 27, 29489, 796203);
INSERT INTO compras VALUES ('cp016', 'pro7', '502006', '2024-10-24', 24, 47362, 1136688);
INSERT INTO compras VALUES ('cp017', 'pro7', '502006', '2024-02-06', 37, 47362, 1752394);
INSERT INTO compras VALUES ('cp018', 'pro7', '502006', '2024-03-07', 24, 47362, 1136688);
INSERT INTO compras VALUES ('cp019', 'pro4', '74401', '2024-10-03', 27, 52446, 1416042);
INSERT INTO compras VALUES ('cp020', 'pro4', '74401', '2024-01-25', 30, 52446, 1573380);
INSERT INTO compras VALUES ('cp021', 'pro4', '74401', '2024-10-21', 21, 52446, 1101366);
INSERT INTO compras VALUES ('cp022', 'pro4', '74401', '2024-07-26', 40, 52446, 2097840);
INSERT INTO compras VALUES ('cp023', 'pro4', '74401', '2024-06-08', 33, 52446, 1730718);
INSERT INTO compras VALUES ('cp024', 'pro2', '74402', '2024-06-14', 7, 86256, 603792);
INSERT INTO compras VALUES ('cp025', 'pro2', '74402', '2024-01-19', 19, 86256, 1638864);
INSERT INTO compras VALUES ('cp026', 'pro2', '74402', '2024-04-27', 13, 86256, 1121328);
INSERT INTO compras VALUES ('cp027', 'pro2', '74402', '2024-08-31', 35, 86256, 3018960);
INSERT INTO compras VALUES ('cp028', 'pro2', '74403', '2024-04-21', 9, 49412, 444708);
INSERT INTO compras VALUES ('cp029', 'pro2', '74403', '2024-05-12', 39, 49412, 1927068);
INSERT INTO compras VALUES ('cp030', 'pro2', '74403', '2024-09-30', 29, 49412, 1432948);
INSERT INTO compras VALUES ('cp031', 'pro2', '74403', '2024-12-14', 39, 49412, 1927068);
INSERT INTO compras VALUES ('cp032', 'pro2', '74403', '2024-08-16', 10, 49412, 494120);
INSERT INTO compras VALUES ('cp033', 'pro8', '74404', '2024-03-25', 24, 46355, 1112520);
INSERT INTO compras VALUES ('cp034', 'pro8', '74404', '2024-04-09', 35, 46355, 1622425);
INSERT INTO compras VALUES ('cp035', 'pro5', '74405', '2024-11-23', 11, 33185, 365035);
INSERT INTO compras VALUES ('cp036', 'pro5', '74405', '2024-01-04', 28, 33185, 929180);
INSERT INTO compras VALUES ('cp037', 'pro5', '74405', '2024-05-09', 14, 33185, 464590);
INSERT INTO compras VALUES ('cp038', 'pro5', '74405', '2024-06-14', 40, 33185, 1327400);
INSERT INTO compras VALUES ('cp039', 'pro5', '74405', '2024-11-26', 6, 33185, 199110);
INSERT INTO compras VALUES ('cp040', 'pro5', '74406', '2024-05-12', 24, 53079, 1273896);
INSERT INTO compras VALUES ('cp041', 'pro5', '74406', '2024-06-17', 12, 53079, 636948);
INSERT INTO compras VALUES ('cp042', 'pro5', '74406', '2024-02-09', 30, 53079, 1592370);
INSERT INTO compras VALUES ('cp043', 'pro2', '802501', '2024-01-22', 27, 61070, 1648890);
INSERT INTO compras VALUES ('cp044', 'pro2', '802501', '2024-02-24', 17, 61070, 1038190);
INSERT INTO compras VALUES ('cp045', 'pro2', '802501', '2024-02-18', 16, 61070, 977120);
INSERT INTO compras VALUES ('cp046', 'pro4', '802502', '2024-07-14', 33, 87367, 2883111);
INSERT INTO compras VALUES ('cp047', 'pro4', '802502', '2024-04-09', 12, 87367, 1048404);
INSERT INTO compras VALUES ('cp048', 'pro4', '802502', '2024-08-04', 33, 87367, 2883111);
INSERT INTO compras VALUES ('cp049', 'pro4', '802502', '2024-02-24', 15, 87367, 1310505);
INSERT INTO compras VALUES ('cp050', 'pro4', '802502', '2024-10-30', 7, 87367, 611569);
INSERT INTO compras VALUES ('cp051', 'pro2', '802503', '2024-06-14', 9, 64059, 576531);
INSERT INTO compras VALUES ('cp052', 'pro2', '802503', '2024-04-18', 10, 64059, 640590);
INSERT INTO compras VALUES ('cp053', 'pro2', '802503', '2024-09-03', 28, 64059, 1793652);
INSERT INTO compras VALUES ('cp054', 'pro2', '802503', '2024-12-08', 22, 64059, 1409298);
INSERT INTO compras VALUES ('cp055', 'pro1', '802504', '2024-05-18', 18, 45018, 810324);
INSERT INTO compras VALUES ('cp056', 'pro1', '802504', '2024-08-16', 19, 45018, 855342);
INSERT INTO compras VALUES ('cp057', 'pro8', '802505', '2024-03-10', 25, 47408, 1185200);
INSERT INTO compras VALUES ('cp058', 'pro8', '802505', '2024-04-18', 35, 47408, 1659280);
INSERT INTO compras VALUES ('cp059', 'pro8', '802505', '2024-11-20', 9, 47408, 426672);
INSERT INTO compras VALUES ('cp060', 'pro8', '802505', '2024-03-10', 24, 47408, 1137792);
INSERT INTO compras VALUES ('cp061', 'pro8', '802505', '2024-12-02', 32, 47408, 1517056);
INSERT INTO compras VALUES ('cp062', 'pro6', '802506', '2024-08-19', 32, 55883, 1788256);
INSERT INTO compras VALUES ('cp063', 'pro6', '802506', '2024-01-07', 31, 55883, 1732373);
INSERT INTO compras VALUES ('cp064', 'pro6', '802506', '2024-10-30', 22, 55883, 1229426);
INSERT INTO compras VALUES ('cp065', 'pro7', '703801', '2024-05-27', 17, 138106, 2347802);
INSERT INTO compras VALUES ('cp066', 'pro7', '703801', '2024-07-26', 29, 138106, 4005074);
INSERT INTO compras VALUES ('cp067', 'pro7', '703801', '2024-09-06', 33, 138106, 4557498);
INSERT INTO compras VALUES ('cp068', 'pro7', '703801', '2024-11-29', 15, 138106, 2071590);
INSERT INTO compras VALUES ('cp069', 'pro1', '703802', '2024-11-02', 10, 226358, 2263580);
INSERT INTO compras VALUES ('cp070', 'pro1', '703802', '2024-06-20', 33, 226358, 7469814);
INSERT INTO compras VALUES ('cp071', 'pro1', '703802', '2024-10-03', 28, 226358, 6338024);
INSERT INTO compras VALUES ('cp072', 'pro6', '703803', '2024-12-17', 12, 128478, 1541736);
INSERT INTO compras VALUES ('cp073', 'pro6', '703803', '2024-08-25', 24, 128478, 3083472);
INSERT INTO compras VALUES ('cp074', 'pro6', '703803', '2024-04-12', 12, 128478, 1541736);
INSERT INTO compras VALUES ('cp075', 'pro6', '703803', '2024-03-13', 18, 128478, 2312604);
INSERT INTO compras VALUES ('cp076', 'pro6', '703803', '2024-01-25', 11, 128478, 1413258);
INSERT INTO compras VALUES ('cp077', 'pro3', '703804', '2024-09-03', 5, 129291, 646455);
INSERT INTO compras VALUES ('cp078', 'pro3', '703804', '2024-12-26', 26, 129291, 3361566);
INSERT INTO compras VALUES ('cp079', 'pro3', '703804', '2024-12-14', 7, 129291, 905037);
INSERT INTO compras VALUES ('cp080', 'pro8', '703805', '2024-07-29', 11, 98511, 1083621);
INSERT INTO compras VALUES ('cp081', 'pro8', '703805', '2024-07-20', 26, 98511, 2561286);
INSERT INTO compras VALUES ('cp082', 'pro8', '703805', '2024-08-22', 37, 98511, 3644907);
INSERT INTO compras VALUES ('cp083', 'pro8', '703805', '2024-12-20', 37, 98511, 3644907);
INSERT INTO compras VALUES ('cp084', 'pro8', '703805', '2024-11-17', 12, 98511, 1182132);
INSERT INTO compras VALUES ('cp085', 'pro3', '703806', '2024-10-27', 24, 134636, 3231264);
INSERT INTO compras VALUES ('cp086', 'pro3', '703806', '2024-01-01', 33, 134636, 4442988);
INSERT INTO compras VALUES ('cp087', 'pro3', '703806', '2024-10-03', 27, 134636, 3635172);
INSERT INTO compras VALUES ('cp088', 'pro6', '383101', '2024-06-14', 13, 92711, 1205243);
INSERT INTO compras VALUES ('cp089', 'pro6', '383101', '2024-11-14', 6, 92711, 556266);
INSERT INTO compras VALUES ('cp090', 'pro6', '383101', '2024-07-14', 20, 92711, 1854220);
INSERT INTO compras VALUES ('cp091', 'pro6', '383101', '2024-11-29', 38, 92711, 3523018);
INSERT INTO compras VALUES ('cp092', 'pro6', '383101', '2024-11-05', 34, 92711, 3152174);
INSERT INTO compras VALUES ('cp093', 'pro2', '383102', '2024-11-02', 33, 99513, 3283929);
INSERT INTO compras VALUES ('cp094', 'pro2', '383102', '2024-04-15', 13, 99513, 1293669);
INSERT INTO compras VALUES ('cp095', 'pro2', '383102', '2024-12-14', 18, 99513, 1791234);
INSERT INTO compras VALUES ('cp096', 'pro8', '383103', '2024-02-21', 20, 74189, 1483780);
INSERT INTO compras VALUES ('cp097', 'pro8', '383103', '2024-04-24', 14, 74189, 1038646);
INSERT INTO compras VALUES ('cp098', 'pro8', '383103', '2024-11-02', 28, 74189, 2077292);
INSERT INTO compras VALUES ('cp099', 'pro8', '383104', '2024-11-23', 29, 28460, 825340);
INSERT INTO compras VALUES ('cp100', 'pro8', '383104', '2024-07-05', 37, 28460, 1053020);
INSERT INTO compras VALUES ('cp101', 'pro8', '383104', '2024-10-15', 6, 28460, 170760);
INSERT INTO inventario VALUES ('inv01', 'Componente', '502001', 'Cabezal (Sistema 5020)', 81, 'Tiras');
INSERT INTO inventario VALUES ('inv02', 'Componente', '502002', 'Sillar (Sistema 5020)', 25, 'Tiras');
INSERT INTO inventario VALUES ('inv03', 'Componente', '502003', 'Jamba (Sistema 5020)', 118, 'Tiras');
INSERT INTO inventario VALUES ('inv04', 'Componente', '502004', 'Enganche (Sistema 5020)', 41, 'Tiras');
INSERT INTO inventario VALUES ('inv05', 'Componente', '502005', 'Traslape (Sistema 5020)', 62, 'Tiras');
INSERT INTO inventario VALUES ('inv06', 'Componente', '502006', 'Zocalo (Sistema 5020)', 82, 'Tiras');
INSERT INTO inventario VALUES ('inv07', 'Componente', '74401', 'Cabezal (Sistema 744)', 115, 'Tiras');
INSERT INTO inventario VALUES ('inv08', 'Componente', '74402', 'Sillar (Sistema 744)', 20, 'Tiras');
INSERT INTO inventario VALUES ('inv09', 'Componente', '74403', 'Jamba (Sistema 744)', 67, 'Tiras');
INSERT INTO inventario VALUES ('inv10', 'Componente', '74404', 'Enganche (Sistema 744)', 23, 'Tiras');
INSERT INTO inventario VALUES ('inv11', 'Componente', '74405', 'Traslape (Sistema 744)', 55, 'Tiras');
INSERT INTO inventario VALUES ('inv12', 'Componente', '74406', 'Zocalo (Sistema 744)', 30, 'Tiras');
INSERT INTO inventario VALUES ('inv13', 'Componente', '802501', 'Cabezal (Sistema 8025)', 55, 'Tiras');
INSERT INTO inventario VALUES ('inv14', 'Componente', '802502', 'Sillar (Sistema 8025)', 68, 'Tiras');
INSERT INTO inventario VALUES ('inv15', 'Componente', '802503', 'Jamba (Sistema 8025)', 39, 'Tiras');
INSERT INTO inventario VALUES ('inv16', 'Componente', '802504', 'Enganche (Sistema 8025)', 74, 'Tiras');
INSERT INTO inventario VALUES ('inv17', 'Componente', '802505', 'Traslape (Sistema 8025)', 84, 'Tiras');
INSERT INTO inventario VALUES ('inv18', 'Componente', '802506', 'Zocalo (Sistema 8025)', 109, 'Tiras');
INSERT INTO inventario VALUES ('inv19', 'Componente', '703801', 'Cabezal (Sistema 7038)', 85, 'Tiras');
INSERT INTO inventario VALUES ('inv20', 'Componente', '703802', 'Sillar (Sistema 7038)', 95, 'Tiras');
INSERT INTO inventario VALUES ('inv21', 'Componente', '703803', 'Jamba (Sistema 7038)', 108, 'Tiras');
INSERT INTO inventario VALUES ('inv22', 'Componente', '703804', 'Enganche (Sistema 7038)', 72, 'Tiras');
INSERT INTO inventario VALUES ('inv23', 'Componente', '703805', 'Traslape (Sistema 7038)', 32, 'Tiras');
INSERT INTO inventario VALUES ('inv24', 'Componente', '703806', 'Zocalo (Sistema 7038)', 25, 'Tiras');
INSERT INTO inventario VALUES ('inv25', 'Componente', '383101', '1101 (Sistema 3831)', 57, 'Tiras');
INSERT INTO inventario VALUES ('inv26', 'Componente', '383102', '1103 (Sistema 3831)', 15, 'Tiras');
INSERT INTO inventario VALUES ('inv27', 'Componente', '383103', '176 (Sistema 3831)', 84, 'Tiras');
INSERT INTO inventario VALUES ('inv28', 'Componente', '383104', '177 (Sistema 3831)', 15, 'Tiras');
INSERT INTO inventario VALUES ('inv29', 'Vidrio', 'v1', 'Vidrio crudo 5 mm', 64, 'Laminas');
INSERT INTO inventario VALUES ('inv30', 'Vidrio', 'v2', 'Vidrio laminado 3+3', 16, 'Laminas');
INSERT INTO inventario VALUES ('inv31', 'Vidrio', 'v3', 'Vidrio laminado 4+4', 31, 'Laminas');
INSERT INTO inventario VALUES ('inv32', 'Vidrio', 'v4', 'Vidrio templado 6 mm', 16, 'Laminas');
INSERT INTO inventario VALUES ('inv33', 'Vidrio', 'v5', 'Vidrio templado 8 mm', 38, 'Laminas');

COMMIT;
