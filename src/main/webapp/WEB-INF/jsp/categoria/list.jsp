<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Gestión de Categorías</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="container mt-5">
    
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Gestión de Categorías</h2>
        <a href="categoria?action=create" class="btn btn-primary">Nueva Categoría</a>
    </div>
    
    <div class="d-flex justify-content-between mb-3">
        <a href="../index.jsp" class="btn btn-secondary">← Volver al Inicio</a>
        <a href="../producto" class="btn btn-info">Ver Productos</a>
    </div>
    
    <c:if test="${not empty categorias}">
        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Nombre</th>
                        <th>Descripción</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="categoria" items="${categorias}">
                        <tr>
                            <td>${categoria.id}</td>
                            <td>${categoria.nombre}</td>
                            <td>${categoria.descripcion}</td>
                            <td>
                                <a href="categoria?action=edit&id=${categoria.id}" 
                                   class="btn btn-sm btn-warning">Editar</a>
                                <a href="categoria?action=delete&id=${categoria.id}" 
                                   class="btn btn-sm btn-danger"
                                   onclick="return confirm('¿Está seguro de eliminar esta categoría?')">Eliminar</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>
    
    <c:if test="${empty categorias}">
        <div class="alert alert-info">
            <h4>No hay categorías registradas</h4>
            <p>Haga clic en "Nueva Categoría" para agregar la primera categoría.</p>
        </div>
    </c:if>
    
</body>
</html>
