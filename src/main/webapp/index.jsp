<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Lab 7 - Aplicaciones Web con JSTL</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="container mt-5">
    
    <div class="text-center mb-5">
        <h1 class="display-4">Lab 7 - Desarrollo de Aplicaciones Web</h1>
        <p class="lead">Aplicaciones web con JSTL</p>
        <hr>
    </div>
    
    <div class="row">
        <!-- Ejemplos de JSTL -->
        <div class="col-md-6 mb-4">
            <div class="card">
                <div class="card-header bg-primary text-white">
                    <h4 class="mb-0">Ejemplos de JSTL</h4>
                </div>
                <div class="card-body">
                    <p>Ejemplos prácticos de uso de JSTL (JSP Standard Tag Library)</p>
                    <div class="d-grid gap-2">
                        <a href="ejemplo01.jsp" class="btn btn-outline-primary">Ejemplo 01 - Calculadora</a>
                        <a href="ejemplo02.jsp" class="btn btn-outline-primary">Ejemplo 02 - Listado de Cursos</a>
                        <a href="ejemplo03.jsp" class="btn btn-outline-primary">Ejemplo 03 - Manipulación de Datos</a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- CRUD de Aplicación -->
        <div class="col-md-6 mb-4">
            <div class="card">
                <div class="card-header bg-success text-white">
                    <h4 class="mb-0">CRUD de Aplicación</h4>
                </div>
                <div class="card-body">
                    <p>Sistema CRUD completo con JSP, Servlet, MVC y JSTL</p>
                    <div class="d-grid gap-2">
                        <a href="categoria" class="btn btn-outline-success">Gestión de Categorías</a>
                        <a href="producto" class="btn btn-outline-success">Gestión de Productos</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="row mt-4">
        <div class="col-12">
            <div class="card">
                <div class="card-header bg-info text-white">
                    <h4 class="mb-0">Información del Proyecto</h4>
                </div>
                <div class="card-body">
                    <h5>Tecnologías Utilizadas:</h5>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item"><strong>JSP (JavaServer Pages):</strong> Para la presentación de datos</li>
                        <li class="list-group-item"><strong>JSTL (JSP Standard Tag Library):</strong> Para lógica de presentación</li>
                        <li class="list-group-item"><strong>Servlets:</strong> Para el control de la lógica de negocio</li>
                        <li class="list-group-item"><strong>MVC (Model-View-Controller):</strong> Patrón de arquitectura</li>
                        <li class="list-group-item"><strong>Bootstrap 5:</strong> Para el diseño responsivo</li>
                        <li class="list-group-item"><strong>Jakarta EE:</strong> Plataforma de desarrollo</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
    
    <footer class="text-center mt-5">
        <p class="text-muted">Desarrollo de Aplicaciones Web - Lab 7</p>
        <p class="text-muted">Coello Palomino, Ricardo</p>
    </footer>
    
</body>
</html>
