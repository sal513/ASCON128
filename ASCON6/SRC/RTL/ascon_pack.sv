package ascon_pack;

    // État de 320 bits représenté comme 5 mots de 64 bits
    typedef logic[0:4][63:0] type_state;

    // Constante de ronde pour l'addition de constantes
    localparam logic [7:0]  round_constant [0:11] = {8'hF0, 8'hE1, 8'hD2, 8'hC3, 8'hB4, 8'hA5, 8'h96, 8'h87, 8'h78, 8'h69, 8'h5A, 8'h4B};

endpackage : ascon_pack
