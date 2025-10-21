package com.tecsup.lab7_daw.service;

import com.tecsup.lab7_daw.model.Producto;
import com.tecsup.lab7_daw.model.Categoria;
import java.util.*;

/**
 * Servicio para manejar operaciones CRUD de Producto
 */
public class ProductoService {
    private static List<Producto> productos = new ArrayList<>();
    private static int nextId = 1;
    private CategoriaService categoriaService = new CategoriaService();
    
    static {
        // Datos de ejemplo
        productos.add(new Producto(nextId++, "Laptop HP", "Laptop para trabajo", 2500.00, 10, 1));
        productos.add(new Producto(nextId++, "Camiseta", "Camiseta de algodón", 25.00, 50, 2));
        productos.add(new Producto(nextId++, "Mesa de centro", "Mesa de madera", 150.00, 5, 3));
    }
    
    public List<Producto> obtenerTodos() {
        List<Producto> productosConCategoria = new ArrayList<>();
        for (Producto producto : productos) {
            Producto p = new Producto(producto.getId(), producto.getNombre(), 
                                    producto.getDescripcion(), producto.getPrecio(), 
                                    producto.getStock(), producto.getCategoriaId());
            p.setCategoria(categoriaService.obtenerPorId(producto.getCategoriaId()));
            productosConCategoria.add(p);
        }
        return productosConCategoria;
    }
    
    public Producto obtenerPorId(int id) {
        Producto producto = productos.stream()
                .filter(p -> p.getId() == id)
                .findFirst()
                .orElse(null);
        
        if (producto != null) {
            producto.setCategoria(categoriaService.obtenerPorId(producto.getCategoriaId()));
        }
        
        return producto;
    }
    
    public void crear(Producto producto) {
        producto.setId(nextId++);
        productos.add(producto);
    }
    
    public void actualizar(Producto producto) {
        for (int i = 0; i < productos.size(); i++) {
            if (productos.get(i).getId() == producto.getId()) {
                productos.set(i, producto);
                break;
            }
        }
    }
    
    public void eliminar(int id) {
        productos.removeIf(p -> p.getId() == id);
    }
}
