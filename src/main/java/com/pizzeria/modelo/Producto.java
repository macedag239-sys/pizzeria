/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.pizzeria.modelo;

/**
 *
 * @author Gilberto
 */
public class Producto {
    private int idProducto;
    private String nombre;
    private String tamano;
    private double precio;
    private String descripcion;
    private boolean activo;

    public Producto() {
    }

    public Producto(int idProducto, String nombre,
                    String tamano, double precio,
                    String descripcion, boolean activo) {

        this.idProducto = idProducto;
        this.nombre = nombre;
        this.tamano = tamano;
        this.precio = precio;
        this.descripcion = descripcion;
        this.activo = activo;
    }

    public int getIdProducto() {
        return idProducto;
    }

    public void setIdProducto(int idProducto) {
        this.idProducto = idProducto;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getTamano() {
        return tamano;
    }

    public void setTamano(String tamano) {
        this.tamano = tamano;
    }

    public double getPrecio() {
        return precio;
    }

    public void setPrecio(double precio) {
        this.precio = precio;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }
}
