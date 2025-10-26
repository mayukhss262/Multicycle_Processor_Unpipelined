`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.01.2025 16:00:08
// Design Name: 
// Module Name: DCD_38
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


module DCD_38(dcd_in,dcd_out);
    
    input [2:0] dcd_in;
    output reg [7:0] dcd_out;
    
    always @(*) begin
     case (dcd_in)
        3'b000 : dcd_out = 8'b00000001;
        3'b001 : dcd_out = 8'b00000010;
        3'b010 : dcd_out = 8'b00000100;
        3'b011 : dcd_out = 8'b00001000;
        3'b100 : dcd_out = 8'b00010000;
        3'b101 : dcd_out = 8'b00100000;
        3'b110 : dcd_out = 8'b01000000;
        3'b111 : dcd_out = 8'b10000000;
     endcase 
     end
endmodule
