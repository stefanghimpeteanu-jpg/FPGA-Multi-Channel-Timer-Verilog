`timescale 1ns / 1ps

module Decodor
	(
		input logic [1:0] in,
		output logic [3:0] out 
	);

assign out = 1 << in; 
	
endmodule