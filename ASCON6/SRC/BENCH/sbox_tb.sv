//13/03/2024
//tb de la sbox
//KISMA Salim

`timescale 1ns / 1ps
import ascon_pack::*;

// Module de test
module sbox_tb();

    // Déclaration des signaux d'entrée et de sortie pour le DUT
    logic[4:0] sbox_i_s;   // Entrée de la Sbox
    logic[4:0] sbox_o_s;   // Sortie de la Sbox

    // Instance du module S-box à tester
    sbox DUT (
        .sbox_i(sbox_i_s),
        .sbox_o(sbox_o_s)
    );

    // Procédure de test initial
    initial begin
        integer k;
        // Boucle pour tester toutes les entrées possibles de la S-box
        for (k = 0; k < 32; k++) begin
            sbox_i_s = k;       // Applique chaque valeur possible à l'entrée de la Sbox
            #50;                // Attendre 50ns pour observer le comportement et la sortie de la Sbox
        end
    end
endmodule : sbox_tb


