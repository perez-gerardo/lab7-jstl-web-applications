# Lab 7 - Desarrollo de Aplicaciones Web con JSTL

## Conclusiones del Laboratorio

Después de desarrollar este laboratorio de manera práctica, he llegado a las siguientes conclusiones:

### 1. **JSTL simplifica significativamente el desarrollo de JSP**
La JSP Standard Tag Library (JSTL) elimina la necesidad de escribir código Java embebido en las páginas JSP, haciendo el código más limpio, mantenible y fácil de entender. Los tags como `<c:forEach>`, `<c:if>`, `<c:choose>` y `<c:set>` proporcionan una forma declarativa de manejar la lógica de presentación.

### 2. **El patrón MVC mejora la organización del código**
La separación clara entre Modelo (clases de datos y servicios), Vista (JSPs con JSTL) y Controlador (Servlets) permite un desarrollo más estructurado y escalable. Cada componente tiene una responsabilidad específica, facilitando el mantenimiento y las pruebas del sistema.

### 3. **JSTL Core y Functions son herramientas poderosas para manipulación de datos**
Los tags de JSTL Core como `<c:forEach>`, `<c:if>`, `<c:choose>` junto con las funciones de JSTL como `fn:split()`, `fn:toUpperCase()`, `fn:length()` permiten realizar operaciones complejas de manipulación de datos directamente en la capa de presentación sin necesidad de código Java.

### 4. **La integración con Bootstrap mejora la experiencia de usuario**
La combinación de JSP/JSTL con Bootstrap 5 proporciona una interfaz de usuario moderna, responsiva y profesional. Esto demuestra cómo las tecnologías web pueden trabajar juntas para crear aplicaciones atractivas y funcionales.

### 5. **Los Servlets siguen siendo fundamentales para el control de flujo**
Aunque JSTL maneja la lógica de presentación, los Servlets continúan siendo esenciales para controlar el flujo de la aplicación, procesar formularios, manejar operaciones CRUD y coordinar entre el modelo y la vista. La combinación de Servlets + JSP + JSTL forma un stack robusto para aplicaciones web Java.

## Estructura del Proyecto

```
src/main/
├── java/com/tecsup/lab7_daw/
│   ├── model/
│   │   ├── Categoria.java
│   │   └── Producto.java
│   ├── service/
│   │   ├── CategoriaService.java
│   │   └── ProductoService.java
│   └── servlet/
│       ├── CategoriaServlet.java
│       └── ProductoServlet.java
└── webapp/
    ├── WEB-INF/
    │   ├── web.xml
    │   └── jsp/
    │       ├── categoria/
    │       │   ├── list.jsp
    │       │   ├── create.jsp
    │       │   └── edit.jsp
    │       └── producto/
    │           ├── list.jsp
    │           ├── create.jsp
    │           └── edit.jsp
    ├── ejemplo01.jsp
    ├── ejemplo02.jsp
    ├── ejemplo03.jsp
    └── index.jsp
```

## Tecnologías Utilizadas

- **Jakarta EE 6.0**
- **JSP (JavaServer Pages)**
- **JSTL (JSP Standard Tag Library)**
- **Servlets**
- **Bootstrap 5.3.0**
- **Maven**
- **Patrón MVC**

## Funcionalidades Implementadas

### Ejemplos de JSTL:
1. **Calculadora**: Demuestra el uso de `<c:choose>`, `<c:when>`, `<c:if>` y `<c:set>`
2. **Listado de Cursos**: Muestra `<c:forEach>` con arrays de objetos
3. **Manipulación de Datos**: Utiliza funciones JSTL como `fn:split()`, `fn:toUpperCase()`, `fn:length()`

### CRUD Completo:
- **Gestión de Categorías**: Create, Read, Update, Delete
- **Gestión de Productos**: Create, Read, Update, Delete con relación a categorías
- **Interfaz web responsiva** con Bootstrap
- **Validación de formularios** en cliente y servidor

Este laboratorio demuestra la potencia y flexibilidad de JSTL para el desarrollo de aplicaciones web modernas con Java.
