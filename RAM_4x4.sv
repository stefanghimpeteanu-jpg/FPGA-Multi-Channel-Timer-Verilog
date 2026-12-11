`timescale 1ns / 1ps


module RAM_4x4
	(
		    input logic clock,
			input logic [1:0] addr_read,
			output logic [3:0] data_read,
			input logic we,
			input logic [1:0] addr_write,
			input logic [3:0] data_write
    );
    
logic [1:0] memorie_efectiva [0:1];  

always_ff @(*) begin
	data_read = memorie_efectiva[addr_read]; 
end

always_ff @(posedge clock)
begin    
    if(we == 1)
    	begin
    	memorie_efectiva[addr_write] <= data_write; 
    	end 
end    
    
endmodule