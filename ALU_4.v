module ALU_4(
	input wire [3:0] A,
	input wire [3:0] B,
	input wire [2:0] F,
	output wire [3:0] R
);

	wire [3:0] addmux_out, submux_out;
	wire [3:0] add_out, sub_out, mul_out;

	mux_2_to_1 adder_mux(.A(B), .B(4'd1), .sel(F[0]), .R(addmux_out));
	mux_2_to_1 sub_mux(.A(B), .B(4'd1), .sel(F[0]), .R(submux_out));
	adder4 add(.A(A), .B(addmux_out), .R(add_out));
	substract4 sub(.A(A), .B(submux_out), .R(sub_out));
	mul4 mul(.A(A), .B(B), .R(mul_out));
	mux_3_to_2 final_mux(.A(add_out), .B(sub_out), .C(mul_out), .sel(F[2:1]), .R(R));

endmodule	
