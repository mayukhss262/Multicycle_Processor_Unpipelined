`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.02.2025 14:07:54
// Design Name: 
// Module Name: Accumulator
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


module Accumulator(data_in,data_out,out_bus,clk,rst,ld,out_en);

    input clk,rst,ld,out_en;
    input [7:0] data_in;
    output [7:0] data_out,out_bus;
    wire [7:0] d_in;
    wire [7:0] qbar_out;
    
    MUX_21 m7(data_out[7],data_in[7],d_in[7],ld);
    MUX_21 m6(data_out[6],data_in[6],d_in[6],ld);
    MUX_21 m5(data_out[5],data_in[5],d_in[5],ld);
    MUX_21 m4(data_out[4],data_in[4],d_in[4],ld);
    MUX_21 m3(data_out[3],data_in[3],d_in[3],ld);
    MUX_21 m2(data_out[2],data_in[2],d_in[2],ld);
    MUX_21 m1(data_out[1],data_in[1],d_in[1],ld);
    MUX_21 m0(data_out[0],data_in[0],d_in[0],ld);
   
    D_FF_Sync ff7(data_out[7],qbar_out[7],d_in[7],clk,rst);
    D_FF_Sync ff6(data_out[6],qbar_out[6],d_in[6],clk,rst);
    D_FF_Sync ff5(data_out[5],qbar_out[5],d_in[5],clk,rst);
    D_FF_Sync ff4(data_out[4],qbar_out[4],d_in[4],clk,rst);
    D_FF_Sync ff3(data_out[3],qbar_out[3],d_in[3],clk,rst);
    D_FF_Sync ff2(data_out[2],qbar_out[2],d_in[2],clk,rst);
    D_FF_Sync ff1(data_out[1],qbar_out[1],d_in[1],clk,rst);
    D_FF_Sync ff0(data_out[0],qbar_out[0],d_in[0],clk,rst);
    
    bufif1 outbuf7(out_bus[7],data_out[7],out_en);
    bufif1 outbuf6(out_bus[6],data_out[6],out_en);
    bufif1 outbuf5(out_bus[5],data_out[5],out_en);
    bufif1 outbuf4(out_bus[4],data_out[4],out_en);
    bufif1 outbuf3(out_bus[3],data_out[3],out_en);
    bufif1 outbuf2(out_bus[2],data_out[2],out_en);
    bufif1 outbuf1(out_bus[1],data_out[1],out_en);
    bufif1 outbuf0(out_bus[0],data_out[0],out_en);

endmodule
