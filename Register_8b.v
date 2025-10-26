`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.01.2025 14:20:46
// Design Name: 
// Module Name: Register_8b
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


module Register_8b(data_in,data_out,clk,rst,ld,out_en);

    input clk,rst,ld,out_en;
    input [7:0] data_in;
    output [7:0] data_out;
    wire [7:0] d_in;
    wire [7:0] q_out;
    wire [7:0] qbar_out;
    
    MUX_21 m7(q_out[7],data_in[7],d_in[7],ld);
    MUX_21 m6(q_out[6],data_in[6],d_in[6],ld);
    MUX_21 m5(q_out[5],data_in[5],d_in[5],ld);
    MUX_21 m4(q_out[4],data_in[4],d_in[4],ld);
    MUX_21 m3(q_out[3],data_in[3],d_in[3],ld);
    MUX_21 m2(q_out[2],data_in[2],d_in[2],ld);
    MUX_21 m1(q_out[1],data_in[1],d_in[1],ld);
    MUX_21 m0(q_out[0],data_in[0],d_in[0],ld);
   
    D_FF_Sync ff7(q_out[7],qbar_out[7],d_in[7],clk,rst);
    D_FF_Sync ff6(q_out[6],qbar_out[6],d_in[6],clk,rst);
    D_FF_Sync ff5(q_out[5],qbar_out[5],d_in[5],clk,rst);
    D_FF_Sync ff4(q_out[4],qbar_out[4],d_in[4],clk,rst);
    D_FF_Sync ff3(q_out[3],qbar_out[3],d_in[3],clk,rst);
    D_FF_Sync ff2(q_out[2],qbar_out[2],d_in[2],clk,rst);
    D_FF_Sync ff1(q_out[1],qbar_out[1],d_in[1],clk,rst);
    D_FF_Sync ff0(q_out[0],qbar_out[0],d_in[0],clk,rst);
    
    bufif1 outbuf7(data_out[7],q_out[7],out_en);
    bufif1 outbuf6(data_out[6],q_out[6],out_en);
    bufif1 outbuf5(data_out[5],q_out[5],out_en);
    bufif1 outbuf4(data_out[4],q_out[4],out_en);
    bufif1 outbuf3(data_out[3],q_out[3],out_en);
    bufif1 outbuf2(data_out[2],q_out[2],out_en);
    bufif1 outbuf1(data_out[1],q_out[1],out_en);
    bufif1 outbuf0(data_out[0],q_out[0],out_en);

endmodule
