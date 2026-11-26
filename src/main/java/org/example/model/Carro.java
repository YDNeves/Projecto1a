package org.example.model;

public class Carro extends Transporte {
    private int numeroPortas;

    public Carro(String marca, int velocidade, int numeroPortas) {
        super(marca, velocidade);
        this.numeroPortas = numeroPortas;
    }
}
