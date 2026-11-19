package org.example.Model;

public class Transporte {
    protected String marca;
    protected int velocidade;

    public Transporte(String marca, int velocidade) {
        this.marca = marca;
        this.velocidade = velocidade;
    }

    public void mover() {
        System.out.println("O transporte está a mover-se a " + velocidade + " km/h.");
    }
}
