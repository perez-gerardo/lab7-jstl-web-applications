package com.tecsup.lab7_daw.servlet;

import com.tecsup.lab7_daw.model.Producto;
import com.tecsup.lab7_daw.model.Categoria;
import com.tecsup.lab7_daw.service.ProductoService;
import com.tecsup.lab7_daw.service.CategoriaService;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

public class ProductoServlet extends HttpServlet {
    private ProductoService productoService = new ProductoService();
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
                listarProductos(request, response);
                break;
            case "create":
                mostrarFormularioCrear(request, response);
                break;
            case "edit":
                mostrarFormularioEditar(request, response);
                break;
            case "delete":
                eliminarProducto(request, response);
                break;
            default:
                listarProductos(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if ("create".equals(action)) {
            crearProducto(request, response);
        } else if ("update".equals(action)) {
            actualizarProducto(request, response);
        }
    }
    
    private void listarProductos(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Producto> productos = productoService.obtenerTodos();
        request.setAttribute("productos", productos);
        request.getRequestDispatcher("/WEB-INF/jsp/producto/list.jsp").forward(request, response);
    }
    
    private void mostrarFormularioCrear(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Categoria> categorias = categoriaService.obtenerTodas();
        request.setAttribute("categorias", categorias);
        request.getRequestDispatcher("/WEB-INF/jsp/producto/create.jsp").forward(request, response);
    }
    
    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Producto producto = productoService.obtenerPorId(id);
        List<Categoria> categorias = categoriaService.obtenerTodas();
        
        request.setAttribute("producto", producto);
        request.setAttribute("categorias", categorias);
        request.getRequestDispatcher("/WEB-INF/jsp/producto/edit.jsp").forward(request, response);
    }
    
    private void crearProducto(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        double precio = Double.parseDouble(request.getParameter("precio"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        int categoriaId = Integer.parseInt(request.getParameter("categoriaId"));
        
        Producto producto = new Producto();
        producto.setNombre(nombre);
        producto.setDescripcion(descripcion);
        producto.setPrecio(precio);
        producto.setStock(stock);
        producto.setCategoriaId(categoriaId);
        
        productoService.crear(producto);
        response.sendRedirect("producto");
    }
    
    private void actualizarProducto(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        double precio = Double.parseDouble(request.getParameter("precio"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        int categoriaId = Integer.parseInt(request.getParameter("categoriaId"));
        
        Producto producto = new Producto(id, nombre, descripcion, precio, stock, categoriaId);
        productoService.actualizar(producto);
        response.sendRedirect("producto");
    }
    
    private void eliminarProducto(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        productoService.eliminar(id);
        response.sendRedirect("producto");
    }
}
