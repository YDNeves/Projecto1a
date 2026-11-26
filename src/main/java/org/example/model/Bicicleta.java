package org.example.model;

public class Bicicleta extends Transporte {
    private boolean temMarchas;

    public Bicicleta(String marca, int velocidade, boolean temMarchas) {
        super(marca, velocidade);
        this.temMarchas = temMarchas;
    }
}