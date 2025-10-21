<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Nueva Categoría</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="container mt-5">
    
    <h2>Nueva Categoría</h2>
    
    <div class="mb-3">
        <a href="categoria" class="btn btn-secondary">← Volver a Categorías</a>
    </div>
    
    <form action="categoria" method="post" class="row g-3">
        <input type="hidden" name="action" value="create">
        
        <div class="col-md-6">
            <label for="nombre" class="form-label">Nombre *</label>
            <input type="text" class="form-control" id="nombre" name="nombre" required>
        </div>
        
        <div class="col-md-6">
            <label for="descripcion" class="form-label">Descripción</label>
            <input type="text" class="form-control" id="descripcion" name="descripcion">
        </div>
        
        <div class="col-12">
            <button type="submit" class="btn btn-primary">Crear Categoría</button>
            <a href="categoria" class="btn btn-secondary">Cancelar</a>
        </div>
    </form>
    
</body>
</html>
