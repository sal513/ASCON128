//KISMA Salim
//15 avril 2024
//test bench de permutation_xor



`timescale 1ns / 1ps

import ascon_pack::*;

module permutationxor_tb
(

);

    // Définition des signaux de simulation
    logic clock_i_s;           // Signal d'horloge
    type_state state_i_s;      // État initial (entrée de la permutation)
    logic select_i_s;          // Sélecteur pour le multiplexeur
    logic[3:0] round_i_s;      // Numéro de ronde
    logic resetb_i_s;          // Signal de réinitialisation

    logic en_xor_data_i_s;     // Activation du XOR avec les données
    logic en_xor_key_begin_i_s;// Activation du XOR avec la clé au début
    logic[63:0] data_i_s;      // Données à traiter

    logic en_i_s;              // Signal d'activation générale
    logic en_xor_lsb_i_s;      // Activation du XOR avec le LSB
    logic en_xor_key_end_i_s;  // Activation du XOR avec la clé à la fin
    logic[127:0] key_i_s;      // Clé de cryptage

    logic en_out_tag_i_s;      // Activation de la sortie pour le tag
    logic[127:0] tag_o_s;      // Sortie du tag de chiffrement
    logic en_out_cipher_i_s;   // Activation de la sortie pour le chiffre
    logic[63:0] cipher_o_s;    // Sortie du chiffre

    // Instance du module à tester
    permutation DUT (
        .clock_i(clock_i_s),
        .state_i(state_i_s),
        .select_i(select_i_s),
        .round_i(round_i_s),
        .resetb_i(resetb_i_s),
        .tag_o(tag_o_s),
        .data_i(data_i_s),
        .en_i(en_i_s),
        .en_out_tag_i(en_out_tag_i_s),
        .en_xor_data_i(en_xor_data_i_s),
        .en_xor_begin_key_i(en_xor_key_begin_i_s),
        .en_xor_end_key_i(en_xor_key_end_i_s),
        .en_xor_lsb_i(en_xor_lsb_i_s),
        .key_i(key_i_s),
        .en_out_cipher_i(en_out_cipher_i_s),
        .cipher_o(cipher_o_s)
    );

    // Générateur d'horloge
    initial begin
        clock_i_s = 1'b1;
        forever #10 clock_i_s = ~clock_i_s; // Horloge à période de 20 ns
    end

    // Bloc de stimuli
    initial begin
        state_i_s = '{64'h80400c0600000000, 64'h8a55114d1cb6a9a2, 64'hbe263d4d7aecaaff, 64'h4ed0ec0b98c529b7, 64'hc8cddf37bcd0284a};
        select_i_s = 1'b0;
        en_xor_data_i_s = 1'b0;
        en_xor_key_begin_i_s = 1'b0;
        data_i_s = 64'h0;
        en_xor_lsb_i_s = 1'b0;
        en_xor_key_end_i_s = 1'b0;
        key_i_s = 128'h0;
        resetb_i_s = 1'b0;
        en_i_s = 1'b1;
        en_out_tag_i_s = 1'b1;
        en_out_cipher_i_s = 1'b1;
        resetb_i_s = 1'b0;
        round_i_s = 4'h0;
        #4 resetb_i_s = 1'b1; // Activation de la réinitialisation

        #36;
        select_i_s = 1'b1; // Changement du sélecteur après une courte période
        for (integer i = 1; i < 12; i++) begin
            round_i_s = i;
            #20; // Attendre un peu entre chaque ronde
        end
    end
endmodule