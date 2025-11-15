# Guía de Instalación y Pruebas

## 1. Creación de la Base de Datos (PostgreSQL con DBeaver)

1.  **Abrir DBeaver:** Inicia DBeaver.
2.  **Crear una Nueva Conexión:**
    *   Haz clic en `Archivo > Nuevo > Conexión`.
    *   Selecciona `PostgreSQL` y haz clic en `Siguiente`.
    *   Completa los detalles de la conexión (host: `localhost`, puerto: `5432`, usuario y contraseña de tu instalación de PostgreSQL).
3.  **Crear la Base de Datos:**
    *   En el panel de `Navegador de Proyectos`, haz clic derecho en tu conexión de PostgreSQL y selecciona `Crear > Base de Datos`.
    *   Nombra la base de datos como `inventario_db` y haz clic en `Aceptar`.
4.  **Ejecutar el Script SQL:**
    *   Abre un nuevo `Editor SQL` para la base de datos `inventario_db`.
    *   Copia y pega el contenido del archivo `schema.sql` que se encuentra en la raíz de este proyecto.
    *   Ejecuta el script para crear las tablas e insertar los datos de prueba.

## 2. Abrir el Proyecto en Visual Studio Code

1.  **Abrir en VS Code:**
    *   Inicia Visual Studio Code.
    *   Haz clic en `Archivo > Abrir Carpeta...` y selecciona la carpeta `C:\Users\nesh\InventarioBackend`.
2.  **Instalar Extensiones Recomendadas:**
    *   Abre el panel de `Extensiones` (Ctrl+Shift+X).
    *   Busca e instala el "Extension Pack for Java" de Microsoft.

## 3. Ejecutar el Backend (Spring Boot)

1.  **Configurar la Conexión a la Base de Datos:**
    *   Abre el archivo `src/main/resources/application.properties`.
    *   Asegúrate de que las siguientes propiedades estén configuradas correctamente:
        ```properties
        spring.datasource.url=jdbc:postgresql://localhost:5432/inventario_db
        spring.datasource.username=<TU_USUARIO_POSTGRES>
        spring.datasource.password=<TU_CONTRASEÑA_POSTGRES>
        spring.jpa.hibernate.ddl-auto=update
        ```
2.  **Ejecutar la Aplicación:**
    *   Abre el archivo `src/main/java/com/example/inventario/InventarioApplication.java`.
    *   Haz clic en el botón `Run` que aparece sobre el método `main`.

## 4. Pruebas con Postman

1.  **Crear un Nuevo Producto:**
    *   **Método:** `POST`
    *   **URL:** `http://localhost:8080/api/productos`
    *   **Body:** `raw` > `JSON`
    *   **Contenido:**
        ```json
        {
            "nombre": "Nuevo Producto",
            "descripcion": "Descripción del nuevo producto",
            "cantidad": 10,
            "proveedor": {
                "id_proveedor": 1
            }
        }
        ```
    *   Haz clic en `Send`. Deberías recibir una respuesta con el producto creado y un código de estado `201 Created`.

2.  **Consultar el Inventario (Todos los Productos):**
    *   **Método:** `GET`
    *   **URL:** `http://localhost:8080/api/productos`
    *   Haz clic en `Send`. Deberías recibir una lista de todos los productos en la base de datos.
