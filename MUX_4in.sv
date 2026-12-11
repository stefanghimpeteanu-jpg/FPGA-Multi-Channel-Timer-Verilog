`timescale 1ns / 1ps



module MUX_4in(
        input logic [3:0] in0,
        input logic [3:0] in1,
        input logic [3:0] in2,
        input logic [3:0] in3,
        input logic [1:0] sel,
        output logic [3:0] out
    );
    
    always_comb begin
        case(sel)
            0:
            out=in0;
            1:
            out=in1;    
            2:
            out=in2;
            3:
            out=in3;
            
            default: out=in0;  
        endcase
    end
    
    
    
endmodule
