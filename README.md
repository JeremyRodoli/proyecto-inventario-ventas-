# Sistema de Inventario y Ventas – Módulo de Ventas e Historial

## Descripción
Este repositorio contiene el módulo de **Ventas y Historial** desarrollado como parte del proyecto académico de *Introducción al Desarrollo de Aplicaciones Móviles*.

El sistema permite seleccionar productos, registrar la cantidad a vender, validar las existencias en tiempo real y consultar el historial de ventas con fechas y totales.

## 🛠Tecnologías utilizadas
- **Flutter:** Desarrollo de la interfaz móvil.
- **Dart:** Lenguaje de programación.
- **SQLite (sqflite):** Conexión y gestión de la base de datos local.
- **intl:** Formateo de fechas en el historial de ventas.

## Funcionalidades implementadas (Mi parte - Integrante 3)
- Pantalla para registrar ventas seleccionando un producto mediante un `Dropdown`.
- Validación de cantidades (no permite números negativos o vacíos).
- Manejo de errores y avisos cuando el stock es insuficiente.
- Pantalla de historial de ventas con formato de fecha local (día/mes/año).
- Conexión exitosa con la base de datos y la lógica del Integrante 2.

## Estructura de mi módulo

```text
lib/
├── screens/
│   ├── ventas_screen.dart      # Pantalla de registro de ventas
│   └── historial_screen.dart   # Pantalla de consulta de historial
└── database/
    └── database_helper.dart    # Base de datos (Integrante 2)