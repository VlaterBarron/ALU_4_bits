module mul4(
	input wire [3:0] A,
	input wire [3:0] B,
	output wire [3:0] R
);
	wire [7:0] r;
	
	assign r = A * B;
	assign R = r[3:0];

endmodule
