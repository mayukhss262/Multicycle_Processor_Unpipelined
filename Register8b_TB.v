`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.01.2025 14:36:55
// Design Name: 
// Module Name: Register8b_TB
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


module Register8b_TB();

reg clk=0;
reg rst=1;
reg ld=1;
reg out_en=0;
reg [7:0] data_in = 8'b00100100;
wire [7:0] data_out;

Register_8b dut(data_in,data_out,clk,rst,ld,out_en);

always #2 clk=~clk;

initial begin
  #5 rst=0; out_en=1;
  #10 ld=1;
  #20 ld=0;
  #20 out_en=0;
  #15 $finish;
end
endmodule
