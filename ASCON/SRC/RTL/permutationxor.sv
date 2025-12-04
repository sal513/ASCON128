//KISMA Salim
//15 avril 2024
//fichier source de permutation_xor


`timescale 1ns / 1ps

import ascon_pack::*;

// Module de permutation intégrant toutes les étapes de transformation 

module permutationxor (
    // Horloge et reset
    input logic clock_i,
    input logic resetb_i,

    // Données d'entrée
    input type_state state_i,
    input logic[63:0] data_i,
    input logic[127:0] key_i,

    // Commandes de fonctionnement
    input logic select_i,
    input logic en_xor_data_i,
    input logic en_xor_begin_key_i,
    input logic en_xor_lsb_i,
    input logic en_xor_end_key_i,
    input logic en_i,
    input logic en_out_tag_i,
    input logic en_out_cipher_i,

    // Paramètre de la ronde
    input logic[3:0] round_i,

    // Sorties
    output logic[127:0] tag_o,
    output logic[63:0] cipher_o
);

    // Signaux internes pour connecter les différentes étapes de la permutation
    type_state mux_to_state_s, round_to_sbox_s, sbox_to_diffusion_s, diffusion_to_xor_end_s, state_s, xor_begin_to_round_s, xor_end_to_state_s;

    // Multiplexeur pour sélectionner l'état actuel ou l'état intermédiaire pour le traitement
    mux_state state_mux (
        .sel_i(select_i),
        .data1_i(state_i),
        .data2_i(state_s),
        .data_o(mux_to_state_s)
    );

    // XOR initial pour traiter les données en entrée avec la clé
    xor_begin_perm xor_begin (
        .en_xor_data_i(en_xor_data_i),
        .en_xor_begin_key_i(en_xor_begin_key_i),
        .key_i(key_i),
        .data_i(data_i),
        .state_i(mux_to_state_s),
        .state_o(xor_begin_to_round_s)
    );

    // Addition de la constante dans la ronde de permutation
    constant_addition ca (
        .state_i(xor_begin_to_round_s),
        .round_i(round_i),
        .state_o(round_to_sbox_s)
    );

    // Couche de substitution Sbox
    sbox_layer substitution (
        .state_i(round_to_sbox_s),
        .state_o(sbox_to_diffusion_s)
    );

    // Couche de diffusion
    diffusion_layer diffusion (
        .diffusion_i(sbox_to_diffusion_s),
        .diffusion_o(diffusion_to_xor_end_s)
    );

    // XOR final pour finaliser le traitement de la permutation
    xor_end_perm xor_end (
        .en_xor_lsb_i(en_xor_lsb_i),
        .en_xor_end_key_i(en_xor_end_key_i),
        .key_i(key_i),
        .state_i(diffusion_to_xor_end_s),
        .state_o(xor_end_to_state_s)
    );



    // Registre pour stocker l'état final après traitement
    state_register_w_en state_register (
        .clock_i(clock_i),
        .resetb_i(resetb_i),
        .en_i(en_i),
        .data_i(xor_end_to_state_s),
        .data_o(state_s)
    );

    // Registre pour la sortie du tag de chiffrement
    register_w_en #(.nb_bits_g(128)) tag_reg (
        .clock_i(clock_i),
        .resetb_i(resetb_i),
        .en_i(en_out_tag_i),
        .data_i({state_s[3], state_s[4]}),
        .data_o(tag_o)
    );

    // Registre pour la sortie du chiffre
    register_w_en #(.nb_bits_g(64)) cipher_reg (
        .clock_i(clock_i),
        .resetb_i(resetb_i),
        .en_i(en_out_cipher_i),
        .data_i(state_s[0]), 
        .data_o(cipher_o)
    );

endmodule
