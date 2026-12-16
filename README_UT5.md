# StockAR — UT5 Informes

Los módulos anteriores se conservan. Se añade el menú Informes al panel lateral.

## Ejecutar (Android)

En la carpeta que contiene pubspec.yaml:

    flutter pub get
    flutter analyze
    flutter test
    flutter devices
    flutter run

No se ha podido ejecutar Flutter en el entorno de preparación del ZIP. Comprueba los resultados en tu ordenador antes de entregar.

## Datos

El inventario usa la lista de ejemplo de lib/informes/datos/inventario_datos.dart (10 productos, 3 categorías). Los nombres y las cantidades iniciales provienen del proyecto; los precios son de demostración. No se modifica la base de datos SQLite.

assets/data/ventas.json contiene 12 ventas simuladas. El archivo oficial del profesor no se ha facilitado. Sustitúyelo cuando lo tengas. Se acepta una lista JSON o un objeto con ventas/sales, con campos fecha/date (ISO 8601), cliente/customer, producto/product, categoria/category, unidades/units/quantity y precioUnitario/precio_unitario/precio/unitPrice/price (número). Si el formato es diferente, adapta Sale.fromJson y SalesRepository. Una vez comprobado el archivo oficial, cambia sampleData a false en la llamada a SalesReport de sales_screen.dart.

Los cálculos usan céntimos enteros y el IVA del 21 % se redondea una vez sobre la base total.

## Exportación

Abre el menú lateral > Informes. Usa el botón Guardar PDF o el icono de impresión de PdfPreview; selecciona Guardar como PDF en el diálogo de Android, elige Descargas y revisa el nombre. También puedes compartir desde el icono correspondiente.

- Inventario: Todas, sin stock bajo; después activa Solo stock bajo.
- Ventas: Todas las fechas; después selecciona 01/01/2027 a 31/01/2027 y confirma.

## Código

- modelos/product.dart y datos/inventario_datos.dart: modelo y filtros.
- pdf/inventory_table.dart: versión base con TableHelper.fromTextArray y versión mejorada con TableRow repetible.
- pdf/inventory_report.dart y pdf/sales_report.dart: estructura específica.
- pdf/report_template.dart: fuentes Roboto locales, márgenes y cabecera/pie comunes.
- modelos/sale.dart, modelos/sales_summary.dart y datos/sales_repository.dart: lectura, filtros y cálculos.
- pdf/sales_chart.dart: escala y barras según los importes.
- pantallas/: menú, filtros, vista previa, impresión y guardado.
- test/: pruebas de lógica y generación PDF. El test de contador antiguo referenciaba MyApp, que no existía; se sustituye por pruebas de inventario.

## Fuentes

- Enunciado del profesor: Actividades_informes_PDF_Flutter.pdf, pp. 2–6.
- https://pub.dev/packages/pdf
- https://pub.dev/packages/printing
- https://pub.dev/documentation/pdf/latest/widgets/TableHelper-mixin.html
- https://pub.dev/documentation/printing/latest/printing/PdfPreview-class.html

Roboto se distribuye con su licencia incluida en assets/fonts/OFL.txt.
