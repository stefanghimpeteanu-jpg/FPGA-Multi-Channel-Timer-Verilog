`timescale 1ns / 1ps


module Counter_Param
#(parameter WIDTH = 4,parameter LENGTH=9)
(
    input logic clock,
    input logic reset,
    output logic [WIDTH-1:0] count  
);
    
    

always_ff @(posedge clock,posedge reset) begin
    if(reset == 1)
       count <= 0;
    else
    if(count == LENGTH) 
        count <= 0;
    else
        count<=count+1;      
end

endmodule