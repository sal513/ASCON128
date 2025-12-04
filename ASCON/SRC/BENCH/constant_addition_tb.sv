//tb de constant addition
//KISMA Salim
//13/03/2024



`timescale 1ns / 1ps

 import ascon_pack::*;

module constant_addition_tb

	(

	);


    type_state constant_add_i_s;   // État d'entrée de la transformation
    type_state constant_add_o_s;   // État de sortie après l'ajout de la constante
    logic[3:0] round_s;            // Indice de la ronde pour l'addition de la constante


    constant_addition DUT (
        .state_i(constant_add_i_s),
        .state_o(constant_add_o_s),
        .round_i(round_s)
    );

    // Bloc initial pour simuler le fonctionnement du module
    initial begin
        // Initialisation des entrées pour le test
        constant_add_i_s[0] = 64'h80400c0600000000;
        constant_add_i_s[1] = 64'h8a55114d1cb6a9a2;
        constant_add_i_s[2] = 64'hbe263d4d7aecaaff;
        constant_add_i_s[3] = 64'h4ed0ec0b98c529b7;
        constant_add_i_s[4] = 64'hc8cddf37bcd0284a;

        // Définir l'indice de la ronde pour le test, ici ronde 0
        round_s = 4'h0;

        // Attendre 10 ns
        #10;


    end

endmodule : constant_addition_tb






