package com.tecsup.lab7_daw.service;

import com.tecsup.lab7_daw.model.Categoria;
import java.util.*;

/**
 * Servicio para manejar operaciones CRUD de Categoría
 */
public class CategoriaService {
    private static List<Categoria> categorias = new ArrayList<>();
    private static int nextId = 1;
    
    static {
        // Datos de ejemplo
        categorias.add(new Categoria(nextId++, "Electrónicos", "Dispositivos electrónicos y tecnología"));
        categorias.add(new Categoria(nextId++, "Ropa", "Vestimenta y accesorios"));
        categorias.add(new Categoria(nextId++, "Hogar", "Artículos para el hogar"));
    }
    
    public List<Categoria> obtenerTodas() {
        return new ArrayList<>(categorias);
    }
    
    public Categoria obtenerPorId(int id) {
        return categorias.stream()
                .filter(c -> c.getId() == id)
                .findFirst()
                .orElse(null);
    }
    
    public void crear(Categoria categoria) {
        categoria.setId(nextId++);
        categorias.add(categoria);
    }
    
    public void actualizar(Categoria categoria) {
        for (int i = 0; i < categorias.size(); i++) {
            if (categorias.get(i).getId() == categoria.getId()) {
                categorias.set(i, categoria);
                break;
            }
        }
    }
    
    public void eliminar(int id) {
        categorias.removeIf(c -> c.getId() == id);
    }
}
