<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Nuevo Producto</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="container mt-5">
    
    <h2>Nuevo Producto</h2>
    
    <div class="mb-3">
        <a href="producto" class="btn btn-secondary">← Volver a Productos</a>
    </div>
    
    <form action="producto" method="post" class="row g-3">
        <input type="hidden" name="action" value="create">
        
        <div class="col-md-6">
            <label for="nombre" class="form-label">Nombre *</label>
            <input type="text" class="form-control" id="nombre" name="nombre" required>
        </div>
        
        <div class="col-md-6">
            <label for="precio" class="form-label">Precio *</label>
            <input type="number" step="0.01" class="form-control" id="precio" name="precio" required>
        </div>
        
        <div class="col-md-6">
            <label for="stock" class="form-label">Stock *</label>
            <input type="number" class="form-control" id="stock" name="stock" required>
        </div>
        
        <div class="col-md-6">
            <label for="categoriaId" class="form-label">Categoría *</label>
            <select class="form-select" id="categoriaId" name="categoriaId" required>
                <option value="">Seleccionar categoría</option>
                <c:forEach var="categoria" items="${categorias}">
                    <option value="${categoria.id}">${categoria.nombre}</option>
                </c:forEach>
            </select>
        </div>
        
        <div class="col-12">
            <label for="descripcion" class="form-label">Descripción</label>
            <textarea class="form-control" id="descripcion" name="descripcion" rows="3"></textarea>
        </div>
        
        <div class="col-12">
            <button type="submit" class="btn btn-primary">Crear Producto</button>
            <a href="producto" class="btn btn-secondary">Cancelar</a>
        </div>
    </form>
    
</body>
</html>
