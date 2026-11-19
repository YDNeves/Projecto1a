package org.example.Model;

public class Aviao extends Transporte {
    private double altitudeMaxima;

    public Aviao(String marca, int velocidade, double altitudeMaxima) {
        super(marca, velocidade);
        this.altitudeMaxima = altitudeMaxima;
    }
}
