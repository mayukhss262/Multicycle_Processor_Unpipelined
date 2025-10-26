`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.02.2025 23:20:30
// Design Name: 
// Module Name: Mod5_UpCounter_TB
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


module Mod5_UpCounter_TB();

reg clk=0;
reg rst=1;
wire [2:0] cntr;
Mod5_UpCounter dut(clk,rst,cntr);

always #2 clk=~clk;

initial begin 
#5 rst=0;
#100 $finish;
end
endmodule
