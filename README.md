# ¿Dónde está el dinero de una empresa de ventanas? Análisis de ventas, compras e inventario

**En una frase:** analicé los datos de una empresa que fabrica ventanas de vidrio y aluminio para saber **qué vende más, a quién le vende, a quién le compra y qué piezas se le van a acabar**.

> Los datos son **ficticios** (los creé yo, inspirados en mi trabajo). Sirven para mostrar cómo analizo; no describen una empresa real.

![Dashboard: página Resumen](images/dashboard_resumen.png)

## Resumen en 30 segundos

- El año suma **$67,8 millones** en **150 ventas**: cada venta vale, en promedio, unos **$452.000**.
- Las ventas **suben y bajan mucho durante el año**: abril y julio son los mejores meses, y agosto y octubre venden unas tres veces menos.
- **Pocos clientes pesan mucho:** los 10 mejores compran casi la mitad (45,5 %) de todo lo que se vende.
- **Dos piezas se van a acabar pronto:** les queda inventario para menos de 3 meses.
- Recomiendo **comprar a tiempo esas piezas**, **preparar las compras antes de los meses fuertes** y **cuidar a los clientes más grandes**.

## Por qué hice este proyecto

Trabajo en compras e inventarios de una importadora de vidrio y aluminio. Todos los días hay que decidir **cuánto comprar, a quién y cuándo**. Quise mostrar cómo se responden esas preguntas con datos, usando las herramientas que se usan en un trabajo de analista: **SQL** y **Power BI**.

**La pregunta que quise responder:** ¿dónde se concentra el dinero del negocio y cómo se comportan las compras y el inventario frente a lo que se vende?

## Los datos, explicados fácil

La empresa guarda su información en **9 tablas**, parecidas a hojas de Excel que se conectan entre sí. Por ejemplo, cada venta apunta a un cliente, a un tipo de ventana y a un tipo de vidrio.

| Tabla | Qué guarda | Filas |
|---|---|---|
| `ventas` | Cada ventana vendida: cliente, tipo, vidrio, fecha y precio | 150 |
| `clientes` | Las constructoras y obras que compran | 40 |
| `sistemas` | Las líneas de ventanas de aluminio que se fabrican | 5 |
| `vidrios` | Los tipos de vidrio (templado, laminado...) | 5 |
| `componentes` | Las piezas de aluminio de cada línea (cabezal, sillar, jamba...) | 28 |
| `proveedores` | A quién se le compra el aluminio | 8 |
| `cotizaciones` | Los precios que ofrecen los proveedores | 87 |
| `compras` | Lo que realmente se compró | 101 |
| `inventario` | Cuánto hay hoy en bodega | 33 |

![Cómo se conectan las tablas](images/esquema_ventaneria.png)

## Qué herramientas usé y para qué

- **PostgreSQL y SQL:** una base de datos y el lenguaje para hacerle preguntas. Escribí 8 consultas, una por cada pregunta del proyecto. Están en [`proyecto1_ventaneria.sql`](proyecto1_ventaneria.sql), con un comentario antes de cada una.
- **Power BI:** un programa para convertir los datos en un **dashboard**, es decir, una página con tarjetas y gráficos que se pueden filtrar (por ejemplo, por ciudad).
- **Comprobación:** cada número del dashboard lo comparé con el resultado de la consulta en SQL, para asegurarme de que coinciden.

## Qué encontré

**1. Las ventas dependen mucho de la época del año.**
Abril ($8,7 millones) y julio ($8,6 millones) son los mejores meses. Agosto ($2,7 millones) y octubre ($2,9 millones) venden unas tres veces menos.
*Qué significa:* hay que prepararse (inventario y personal) antes de los meses fuertes, y entender por qué caen los otros.

**2. Unos pocos clientes concentran casi la mitad de las ventas.**
Los 10 mejores clientes aportan el **45,5 %** del total. Tres de ellos se llaman "Urbanismo Capital" (números 29, 25 y 28): si fueran la misma empresa, juntos serían el cliente más grande, con el 13,5 %.
*Qué significa:* perder a uno de estos clientes dolería mucho, así que vale la pena cuidarlos.

**3. Bogotá y Cali son los mercados más fuertes.**
Entre las dos suman casi el **44 %** de lo vendido.

**4. Una línea de ventanas y un tipo de vidrio dominan.**
El Sistema Proyectante representa el 37 % de las ventas y el vidrio templado de 6 mm el 39 %. También encontré que el Sistema 744 tiene más ventas que el Monumental pero suma menos dinero: **vender más veces no siempre es vender más dinero**.

**5. Las compras dependen de pocos proveedores.**
Tres proveedores (Distribuidora de Aluminios Andina, Aluminios de la Sabana y Perfiles y Aluminios JR) reciben el **51 %** de lo que se compra.
*Qué significa:* si uno de ellos falla, la empresa se complica.

**6. Hay piezas que se van a acabar pronto.**
Medí la **cobertura del inventario**: para cuántos meses alcanza lo que hay en bodega, al ritmo al que se compra. Las piezas **177 y 1103 de la línea 3831** alcanzan para menos de **3 meses**.
*Qué significa:* hay que reponerlas ya, antes de quedarse sin material para fabricar.

**7. Se pagó menos de lo cotizado.**
En las 5 piezas con más diferencia, lo pagado fue unos **$9,2 millones** menor que el precio promedio cotizado.

![Dashboard: compras e inventario](images/dashboard_compras_inventario.png)

## Qué recomiendo

1. **Reponer ya** las piezas 177 y 1103 de la línea 3831, y revisar Traslape, Sillar y Zócalo, que están por debajo de 4 meses.
2. **Comprar con anticipación** antes de abril y julio.
3. **Revisar si los tres "Urbanismo Capital" son la misma empresa** y, si lo son, atenderla como cliente clave.
4. **Investigar por qué caen las ventas en agosto y octubre**, para ver si se pueden suavizar.
5. **Buscar proveedores alternativos** para las piezas más críticas, para depender menos de tres.

## Límites de este análisis

- **Los datos son inventados.** Muestran el método, no la realidad de una empresa.
- **No analicé la rentabilidad:** todas las ventas tienen el mismo margen, y las compras suman más que las ventas, algo que pasa porque los datos son simulados.
- **Medí la demanda con las compras del año**, porque no hay un registro del consumo real de cada pieza.
- **Todas las compras se hicieron al precio más bajo cotizado**, así que el "ahorro" siempre sale positivo.

## Qué hay en este repositorio

```
├── README.md                       # esta explicación
├── proyecto1_ventaneria.sql        # las 8 consultas, con comentarios
├── ventaneria_postgres.sql         # crea y carga la base de datos
├── proyecto1_ventaneria.pbix       # el dashboard de Power BI
└── images/                         # esquema y capturas del dashboard
```

## Autor

[Sergio Alejandro Baquero Rojas] · Profesional en Negocios Internacionales con experiencia en compras e inventarios, en transición a analista de datos.
[https://www.linkedin.com/in/sergiobaquerorojas/]
