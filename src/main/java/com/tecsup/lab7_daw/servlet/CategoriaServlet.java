package com.tecsup.lab7_daw.servlet;

import com.tecsup.lab7_daw.model.Categoria;
import com.tecsup.lab7_daw.service.CategoriaService;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

public class CategoriaServlet extends HttpServlet {
    private CategoriaService categoriaService = new CategoriaService();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "list";
        }
        
        switch (action) {
            case "list":
                listarCategorias(request, response);
                break;
            case "create":
                mostrarFormularioCrear(request, response);
                break;
            case "edit":
                mostrarFormularioEditar(request, response);
                break;
            case "delete":
                eliminarCategoria(request, response);
                break;
            default:
                listarCategorias(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if ("create".equals(action)) {
            crearCategoria(request, response);
        } else if ("update".equals(action)) {
            actualizarCategoria(request, response);
        }
    }
    
    private void listarCategorias(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Categoria> categorias = categoriaService.obtenerTodas();
        request.setAttribute("categorias", categorias);
        request.getRequestDispatcher("/WEB-INF/jsp/categoria/list.jsp").forward(request, response);
    }
    
    private void mostrarFormularioCrear(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/jsp/categoria/create.jsp").forward(request, response);
    }
    
    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Categoria categoria = categoriaService.obtenerPorId(id);
        request.setAttribute("categoria", categoria);
        request.getRequestDispatcher("/WEB-INF/jsp/categoria/edit.jsp").forward(request, response);
    }
    
    private void crearCategoria(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        
        Categoria categoria = new Categoria();
        categoria.setNombre(nombre);
        categoria.setDescripcion(descripcion);
        
        categoriaService.crear(categoria);
        response.sendRedirect("categoria");
    }
    
    private void actualizarCategoria(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        
        Categoria categoria = new Categoria(id, nombre, descripcion);
        categoriaService.actualizar(categoria);
        response.sendRedirect("categoria");
    }
    
    private void eliminarCategoria(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        categoriaService.eliminar(id);
        response.sendRedirect("categoria");
    }
}
