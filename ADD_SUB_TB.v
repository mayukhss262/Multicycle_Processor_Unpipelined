`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.02.2025 12:46:17
// Design Name: 
// Module Name: ADD_SUB_TB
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


module ADD_SUB_TB();

    reg [7:0] a = 8'b10000100;
    reg [7:0] b = 8'b01000010;
    reg mode = 0;
    wire [7:0] result;
    
    ADD_SUB dut(a,b,mode,result);
    
    initial begin
        #5 mode=1;
        #10 a = 8'b00001000;
        #20 mode=0;
        #10 $finish; 
    end
endmodule
