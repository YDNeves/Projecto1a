package org.example.Model;

public class Carro extends Transporte {
    private int numeroPortas;

    public Carro(String marca, int velocidade, int numeroPortas) {
        super(marca, velocidade);
        this.numeroPortas = numeroPortas;
    }
}
