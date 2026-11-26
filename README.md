# Mesa Clara

Demo móvil para planear una comida y calcular el saldo de mercado. Abre index.html en Chrome, Edge o Firefox. La demo conserva los cambios localmente mediante localStorage, en un único espacio de trabajo por navegador. No pide cuenta ni datos bancarios. La selección inicial usa datos ficticios en COP.

## Recorrido sugerido

1. Conserva Arroz y Huevos en la despensa.
2. Elige Arroz con huevo y aguacate y arma la lista. Tomate, aguacate y queso suman $18.000.
3. Comprueba el saldo actual de $55.000 y el proyectado de $37.000.
4. Registra una compra real de $17.500. El saldo disponible queda en $37.500.
5. Recarga para verificar la persistencia. Reiniciar demo requiere confirmación.

## Datos y despliegue

schema.sql contiene el esquema relacional SQLite para la migración a servidor. La persistencia operativa de esta versión usa localStorage. budget y recipe corresponden a workspace, pantry a pantry, list a shopping_item y expenses a expense. En la migración, registrar una compra e insertar su gasto y vaciar la lista en la misma transacción. Habilitar autenticación y aislamiento por workspace antes de captar datos de un piloto compartido. El catálogo de tres recetas se mantiene en el código de la demo.

Para servir la versión local por HTTP ejecuta python3 -m http.server 8080 en esta carpeta y abre http://localhost:8080. Para crear el repositorio remoto en GitHub desde una cuenta autorizada, publica index.html, schema.sql y este README. La demo está preparada para GitHub Pages como sitio estático.

## Alcance revisado
El registro de un gasto que excede el saldo y la sustitución de una lista editada piden confirmación. El presupuesto corresponde al período activo. Editarlo conserva los gastos. La demo no incluye cierre automático, sincronización, autenticación, analítica ni pagos.

El esquema requiere SQLite 3.37 o superior. Las columnas de orden preservan la secuencia de la lista y el historial. La vista workspace_balance calcula saldo disponible y costo estimado. Para calcular la proyección, resta estimated_cop de available_cop cuando haya una lista. En un servidor, habilita foreign_keys en cada conexión y valida la identidad y la propiedad del espacio antes de leer o modificar registros. GitHub Pages permite alojar la demo estática desde index.html. La base SQLite solo describe y prepara la migración.
