//KISMA Salim
//21 mars 2024
//Diffusion layer fichier source


`timescale 1ns / 1ps

import ascon_pack::*;

module diffusion_layer
	(
		input type_state diffusion_i,   // État d'entrée de 320 bits (5 mots de 64 bits)
		output type_state diffusion_o   // État de sortie après diffusion
	);
// Diffusion pour le premier mot de 64 bits
	assign diffusion_o[0] = diffusion_i[0] ^ {diffusion_i[0][18:0], diffusion_i[0][63:19]} ^ {diffusion_i[0][27:0], diffusion_i[0][63:28]};
// Diffusion pour le deuxième mot de 64 bits
	assign diffusion_o[1] = diffusion_i[1] ^ {diffusion_i[1][60:0], diffusion_i[1][63:61]} ^ {diffusion_i[1][38:0], diffusion_i[1][63:39]};
// Diffusion pour le troisième mot de 64 bits
	assign diffusion_o[2] = diffusion_i[2] ^ {diffusion_i[2][0], diffusion_i[2][63:1]} ^ {diffusion_i[2][5:0], diffusion_i[2][63:6]};
// Diffusion pour le quatrième mot de 64 bits
	assign diffusion_o[3] = diffusion_i[3] ^ {diffusion_i[3][9:0], diffusion_i[3][63:10]} ^ {diffusion_i[3][16:0], diffusion_i[3][63:17]};
// Diffusion pour le cinquième mot de 64 bits
	assign diffusion_o[4] = diffusion_i[4] ^ {diffusion_i[4][6:0], diffusion_i[4][63:7]} ^ {diffusion_i[4][40:0], diffusion_i[4][63:41]};


endmodule : diffusion_layer
