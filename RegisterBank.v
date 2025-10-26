`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.01.2025 14:37:28
// Design Name: 
// Module Name: RegisterBank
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


module RegisterBank(data_bus,ld,out_en,clk,rst_reg);

    input clk;
    input [5:0] rst_reg;
    input [5:0] ld,out_en;
    inout [7:0] data_bus;
    
    Register_8b R5(data_bus,data_bus,clk,rst_reg[5],ld[5],out_en[5]);
    Register_8b R4(data_bus,data_bus,clk,rst_reg[4],ld[4],out_en[4]);
    Register_8b R3(data_bus,data_bus,clk,rst_reg[3],ld[3],out_en[3]);
    Register_8b R2(data_bus,data_bus,clk,rst_reg[2],ld[2],out_en[2]);
    Register_8b R1(data_bus,data_bus,clk,rst_reg[1],ld[1],out_en[1]);
    Register_8b R0(data_bus,data_bus,clk,rst_reg[0],ld[0],out_en[0]);
    
endmodule
