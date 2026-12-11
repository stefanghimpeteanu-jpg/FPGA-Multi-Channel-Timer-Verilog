`timescale 1ns / 1ps


module Timer
#(parameter factor0=50_000_000)
    (
    input logic [1:0] adresa_cit,
    input logic [1:0] adresa_scrie,
    input logic [3:0] data_scrie,
    input logic we,
    input logic reset,
    input logic clk_100Mhz,
    input logic sel,
    output logic out
    );
    
    logic out_0;
    logic [3:0] ram;
    logic numarator;
     
parameter WIDTH = 4;
parameter LENGTH=9;
    Div_Frecv frecv_0(
        .clk_100Mhz(clk_100Mhz),
        .factor(factor0),
        .rst(reset),
        .clk_out(out_0)
    );
    
    RAM_4x4 Ram_0(
    	.clock(clock_100Mhz),
		.addr_read(adresa_cit),
		.data_read(ram),
		.we(we),
		.addr_write(adresa_scrie),
	    .data_write(data_scrie) 
    );
    
    Counter_Param #(.WIDTH(WIDTH),.LENGTH(LENGTH))Cnt_0(
        .clock(out_0),
        .reset(reset),
        .count(numarator)  
        
    );
    
    MUX_2in mux_0(
        .in0(ram),
        .in1(numarator),
        .sel(sel),
        .out(out)
    
    );
    
endmodule
