module mux_3_to_2(
	input wire [3:0] A,
	input wire [3:0] B,
	input wire [3:0] C,
	input wire [1:0] sel,
	output reg [3:0] R
);


	always @*
		casez (sel)
			2'b00: R = A;
			2'b01: R = B;
			2'b1?: R = C;
		endcase
	
endmodule	