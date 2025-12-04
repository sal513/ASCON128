//KISMA Salim
//fichier source de substitution_layer
//20 mars 2024

`timescale 1ns/1ps


import ascon_pack::*;

// Module sbox_layer : applique la transformation Sbox à chaque bit de l'état

module sbox_layer
(
    input type_state state_i,  // État d'entrée, 320 bits représentés par 5 mots de 64 bits
    output type_state state_o  // État de sortie, format identique à l'entrée
);

// Génération de 64 instances de S-box pour traiter chaque colonne de l'état

genvar i;
generate
    for(i=0; i<64; i++) begin : g_sbox
        sbox sbox_inst(
            // Chaque instance de sbox prend une colonne verticale de l'état comme entrée
            .sbox_i({state_i[0][i], state_i[1][i], state_i[2][i], state_i[3][i], state_i[4][i]}),
            // Et produit une colonne transformée en sortie
            .sbox_o({state_o[0][i], state_o[1][i], state_o[2][i], state_o[3][i], state_o[4][i]})
        );

    end : g_sbox

endgenerate

endmodule : sbox_layer