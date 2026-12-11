`timescale 1ns / 1ps


module Div_Frecv(
    input logic clk_100Mhz,
    input logic [31:0] factor,
    input logic rst,
    output logic clk_out
    );
    
    logic [31:0] count;
   
    always_ff @(posedge clk_100Mhz , posedge rst) begin
        if(rst==1'b1) begin
            clk_out<=1'b0;
            count<=32'd0;
        end
        else 
        if(count==factor-1) begin
            count<=32'd0;
            clk_out=~clk_out;    
        end       
        else begin
            count<=count+1;
        end
    
    end
    
    
endmodule
