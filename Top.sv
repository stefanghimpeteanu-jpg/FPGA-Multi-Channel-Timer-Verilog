`timescale 1ns / 1ps


module Top(
     input logic clk_100Mhz,
     input logic we,
     input logic reset,
     input logic [1:0] adresa_cit,
     input logic [1:0] adresa_scrie,
     input logic [3:0] data_scrie,

     output logic [3:0] out_mux
    );
        
    logic out_10s;
    logic out_1s;
    logic out_100ms;
    logic out_10ms;    
    logic [1:0] cnt;
    
    Timer #(.factor0(500_000_000)) Timer_10s(        
        .adresa_cit(adresa_cit),
        .adresa_scrie(adresa_scrie),
        .data_scrie(data_scrie),
        .we(we),
        .reset(reset),
        .clk_100Mhz(clk_100Mhz),
        .sel(sel),
        .out(out_10s)
    );
    
    Timer #(.factor0(50_000_000)) Timer_1s(        
        .adresa_cit(adresa_cit),
        .adresa_scrie(adresa_scrie),
        .data_scrie(data_scrie),
        .we(we),
        .reset(reset),
        .clk_100Mhz(clk_100Mhz),
        .sel(sel),
        .out(out_1s)
    );
    
    Timer #(.factor0(5_000_000)) Timer_100ms(        
        .adresa_cit(adresa_cit),
        .adresa_scrie(adresa_scrie),
        .data_scrie(data_scrie),
        .we(we),
        .reset(reset),
        .clk_100Mhz(clk_100Mhz),
        .sel(sel),
        .out(out_100ms)
    );
    
    Timer #(.factor0(500_000)) Timer_10ms(        
        .adresa_cit(adresa_cit),
        .adresa_scrie(adresa_scrie),
        .data_scrie(data_scrie),
        .we(we),
        .reset(reset),
        .clk_100Mhz(clk_100Mhz),
        .sel(sel),
        .out(out_10ms)
    );
    
     Counter_Param #(.WIDTH(2),.LENGTH(3))Cnt_0(
        .clock(clk_100Mhz),
        .reset(reset),
        .count(cnt)  
        
    );
    
    
    MUX_4in Mux_0(
        .in0(out_10s),
        .in1(out_1s),
        .in2(out_100ms),
        .in3(out_10ms),
        .sel(cnt),
        .out(out_mux)
    );
endmodule
