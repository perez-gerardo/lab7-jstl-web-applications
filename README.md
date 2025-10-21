# Lab 7 - Desarrollo de Aplicaciones Web con JSTL

Proyecto que implementa aplicaciones web usando JSP, Servlets, MVC y JSTL.

## 🚀 Características

- ✅ 3 ejemplos de JSTL (Calculadora, Listado de Cursos, Manipulación de Datos)
- ✅ CRUD completo con Productos y Categorías
- ✅ Patrón MVC implementado
- ✅ Interfaz moderna con Bootstrap 5
- ✅ Relación entre tablas (Producto-Categoría)

## 🛠️ Tecnologías

- **Java 21**
- **JSP** (JavaServer Pages)
- **JSTL** (JSP Standard Tag Library)
- **Servlets**
- **Bootstrap 5.3.0**
- **Maven**
- **Apache Tomcat 10.1.44**

## 📁 Estructura del Proyecto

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
    │       ├── categoria/ (CRUD views)
    │       └── producto/ (CRUD views)
    ├── ejemplo01.jsp (Calculadora)
    ├── ejemplo02.jsp (Listado de Cursos)
    ├── ejemplo03.jsp (Manipulación de Datos)
    └── index.jsp (Página principal)
```

## 🎯 Funcionalidades

### Ejemplos de JSTL:
1. **Calculadora** - Demuestra `<c:choose>`, `<c:when>`, `<c:if>`, `<c:set>`
2. **Listado de Cursos** - Muestra `<c:forEach>` con arrays de objetos
3. **Manipulación de Datos** - Utiliza funciones JSTL como `fn:split()`, `fn:toUpperCase()`, `fn:length()`

### CRUD Completo:
- **Gestión de Categorías** - Create, Read, Update, Delete
- **Gestión de Productos** - Create, Read, Update, Delete con relación a categorías
- **Interfaz web responsiva** con Bootstrap
- **Validación de formularios** en cliente y servidor

## 🚀 Cómo ejecutar

### Prerrequisitos:
- Java 21+
- Maven 3.6+
- Apache Tomcat 10+

### Pasos:
1. Clonar el repositorio
2. Ejecutar en Tomcat: `mvn clean package`
3. Desplegar el WAR en Tomcat
4. Acceder a: `http://localhost:8080/LAB7_DAW/`

## 📸 Capturas de Pantalla

- Página principal con navegación
- Calculadora JSTL funcionando
- Listado de cursos con tabla
- Manipulación de datos con filtros
- CRUD de categorías y productos

## 👨‍💻 Autor

**Coello Palomino, Ricardo**  
Desarrollo de Aplicaciones Web - 5 - C24 - Sección A - B

## 📝 Conclusiones

1. JSTL simplifica significativamente el desarrollo de JSP
2. El patrón MVC mejora la organización del código
3. JSTL Core y Functions son herramientas poderosas para manipulación de datos
4. La integración con Bootstrap mejora la experiencia de usuario
5. Los Servlets siguen siendo fundamentales para el control de flujo
