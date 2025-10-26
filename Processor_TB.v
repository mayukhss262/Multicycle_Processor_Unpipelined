`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.02.2025 15:54:27
// Design Name: 
// Module Name: Processor_TB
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


module Processor_TB();

    reg clk=0;
    reg init=1; 
    reg [8:0] instr = 9'b000000001;
    reg [7:0] data_in = 8'b00000100;
    wire [7:0] data_out;
    wire [7:0] bus;
    wire [4:0] timestate;
    wire [5:0] ld_reg,oe_reg,rst_reg;
    
    Processor dut(clk,init,instr,data_in,data_out,bus,timestate,ld_reg,oe_reg,rst_reg);
    
    always #5 clk=~clk;
    
    initial begin 
        #7 init=0; 
        #10 instr = 9'b001001000;
        #30 instr = 9'b010001000;
        #25 data_in = 8'b00000010;
        #20 instr = 9'b001010000;
        #20 instr = 9'b010010000;
        #20 instr = 9'b011010001;
        #40 instr = 9'b010001000;
        #50 $finish;
    end
endmodule
