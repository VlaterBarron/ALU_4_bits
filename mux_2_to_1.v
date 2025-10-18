module mux_2_to_1(
	input wire [3:0] A,
	input wire [3:0] B,
	input wire sel,
	output wire [3:0] R
);

	assign R = sel ? B : A;

endmodule	