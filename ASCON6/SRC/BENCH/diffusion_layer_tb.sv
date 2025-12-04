//KISMA Salim
//21 mars 2024
//Diffusion layer fichier source


`timescale 1ns / 1ps

import ascon_pack::*;

module diffusion_layer_tb

(

);


    type_state diffusion_layer_i;   // État d'entrée pour la couche de diffusion
    type_state diffusion_layer_o;   // État de sortie après traitement par la couche de diffusion


    diffusion_layer DUT (
        .diffusion_i(diffusion_layer_i),
        .diffusion_o(diffusion_layer_o)
    );

    // Bloc initial pour la simulation
    initial begin
        // Définition de l'état initial pour le test
        diffusion_layer_i[0] = 64'h78e2cc41faabaa1a;
        diffusion_layer_i[1] = 64'hbc7a2e775aababf7;
        diffusion_layer_i[2] = 64'h4b81c0cbbdb5fc1a;
        diffusion_layer_i[3] = 64'hb22e133e424f0250;
        diffusion_layer_i[4] = 64'h044d33702433805d;


        #10; // Attendre 10 ns pour permettre aux changements de se propager


    end

endmodule : diffusion_layer_tb

