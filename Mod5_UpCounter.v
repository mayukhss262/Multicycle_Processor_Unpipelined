`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.02.2025 23:11:22
// Design Name: 
// Module Name: Mod5_UpCounter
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


module Mod5_UpCounter(clk,rst,count);
    input clk,rst;
    output [2:0] count;
    wire w,y;
    and g1(w,count[1],count[0]);
    not g2(y,count[2]);
    JK_FF_Sync ff2(w,1'b1,count[2],clk,rst);
    JK_FF_Sync ff1(count[0],count[0],count[1],clk,rst);
    JK_FF_Sync ff0(y,1'b1,count[0],clk,rst);
endmodule
