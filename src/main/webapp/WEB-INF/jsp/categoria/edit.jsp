<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Editar Categoría</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="container mt-5">
    
    <h2>Editar Categoría</h2>
    
    <div class="mb-3">
        <a href="categoria" class="btn btn-secondary">← Volver a Categorías</a>
    </div>
    
    <form action="categoria" method="post" class="row g-3">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="id" value="${categoria.id}">
        
        <div class="col-md-6">
            <label for="nombre" class="form-label">Nombre *</label>
            <input type="text" class="form-control" id="nombre" name="nombre" 
                   value="${categoria.nombre}" required>
        </div>
        
        <div class="col-md-6">
            <label for="descripcion" class="form-label">Descripción</label>
            <input type="text" class="form-control" id="descripcion" name="descripcion" 
                   value="${categoria.descripcion}">
        </div>
        
        <div class="col-12">
            <button type="submit" class="btn btn-primary">Actualizar Categoría</button>
            <a href="categoria" class="btn btn-secondary">Cancelar</a>
        </div>
    </form>
    
</body>
</html>
