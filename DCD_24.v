`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.02.2025 13:01:34
// Design Name: 
// Module Name: DCD_24
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module DCD_24(dcd_in,dcd_out);
    input [1:0] dcd_in;
    output reg [3:0] dcd_out;
    
    always @(*) begin
    case(dcd_in)
        2'b00 : dcd_out=4'b0001;
        2'b01 : dcd_out=4'b0010;
        2'b10 : dcd_out=4'b0100;
        2'b11 : dcd_out=4'b1000;
     endcase
     end
endmodule
