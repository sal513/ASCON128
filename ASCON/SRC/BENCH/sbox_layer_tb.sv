//KISMA Salim
//tb de sbox_layer
//20 mars 2024



`timescale 1ns / 1ps

import ascon_pack::*;

// Module de test pour la couche de substitution

module sbox_layer_tb();

    type_state state_i;   // État d'entrée pour la couche Sbox
    type_state state_o;   // État de sortie après traitement par la couche Sbox

    // Instanciation du module à tester
    sbox_layer DUT (
        .state_i(state_i),
        .state_o(state_o)
    );

    // Bloc initial pour la simulation
    initial begin
        // Définition de l'état initial pour le test
        state_i = 320'h80400c0600000000_8a55114d1cb6a9a2_be263d4d7aecaa0f_4ed0ec0b98c529b7_c8cddf37bcd0284a;

        #10; // Attendre 10 ns pour permettre aux changements de se propager

    end

endmodule : sbox_layer_tb