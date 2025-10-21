<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Gestión de Productos</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="container mt-5">
    
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Gestión de Productos</h2>
        <a href="producto?action=create" class="btn btn-primary">Nuevo Producto</a>
    </div>
    
    <div class="d-flex justify-content-between mb-3">
        <a href="../index.jsp" class="btn btn-secondary">← Volver al Inicio</a>
        <a href="../categoria" class="btn btn-info">Ver Categorías</a>
    </div>
    
    <c:if test="${not empty productos}">
        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Nombre</th>
                        <th>Descripción</th>
                        <th>Precio</th>
                        <th>Stock</th>
                        <th>Categoría</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="producto" items="${productos}">
                        <tr>
                            <td>${producto.id}</td>
                            <td>${producto.nombre}</td>
                            <td>${producto.descripcion}</td>
                            <td>S/ ${producto.precio}</td>
                            <td>${producto.stock}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty producto.categoria}">
                                        ${producto.categoria.nombre}
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-muted">Sin categoría</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <a href="producto?action=edit&id=${producto.id}" 
                                   class="btn btn-sm btn-warning">Editar</a>
                                <a href="producto?action=delete&id=${producto.id}" 
                                   class="btn btn-sm btn-danger"
                                   onclick="return confirm('¿Está seguro de eliminar este producto?')">Eliminar</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>
    
    <c:if test="${empty productos}">
        <div class="alert alert-info">
            <h4>No hay productos registrados</h4>
            <p>Haga clic en "Nuevo Producto" para agregar el primer producto.</p>
        </div>
    </c:if>
    
</body>
</html>
