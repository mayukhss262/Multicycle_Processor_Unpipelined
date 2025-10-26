`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.01.2025 15:33:36
// Design Name: 
// Module Name: InstructionRegister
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


module InstructionRegister(data_in,data_out,clk,ld);

    input clk,ld;
    input [8:0] data_in;
    output [8:0] data_out;
    wire [8:0] d_in;
    wire [8:0] q_out;
    wire [8:0] qbar_out;
    wire rst;
    
    MUX_21 m8(data_out[8],data_in[8],d_in[8],ld);
    MUX_21 m7(data_out[7],data_in[7],d_in[7],ld);
    MUX_21 m6(data_out[6],data_in[6],d_in[6],ld);
    MUX_21 m5(data_out[5],data_in[5],d_in[5],ld);
    MUX_21 m4(data_out[4],data_in[4],d_in[4],ld);
    MUX_21 m3(data_out[3],data_in[3],d_in[3],ld);
    MUX_21 m2(data_out[2],data_in[2],d_in[2],ld);
    MUX_21 m1(data_out[1],data_in[1],d_in[1],ld);
    MUX_21 m0(data_out[0],data_in[0],d_in[0],ld);
   
    D_FF_Sync ff8(data_out[8],qbar_out[8],d_in[8],clk,rst);
    D_FF_Sync ff7(data_out[7],qbar_out[7],d_in[7],clk,rst);
    D_FF_Sync ff6(data_out[6],qbar_out[6],d_in[6],clk,rst);
    D_FF_Sync ff5(data_out[5],qbar_out[5],d_in[5],clk,rst);
    D_FF_Sync ff4(data_out[4],qbar_out[4],d_in[4],clk,rst);
    D_FF_Sync ff3(data_out[3],qbar_out[3],d_in[3],clk,rst);
    D_FF_Sync ff2(data_out[2],qbar_out[2],d_in[2],clk,rst);
    D_FF_Sync ff1(data_out[1],qbar_out[1],d_in[1],clk,rst);
    D_FF_Sync ff0(data_out[0],qbar_out[0],d_in[0],clk,rst);
  
endmodule
