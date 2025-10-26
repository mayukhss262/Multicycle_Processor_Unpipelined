`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.01.2025 15:04:01
// Design Name: 
// Module Name: Processor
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

//INSTRUCTION FORMAT (9BIT) : I8 I7 I6 I5 I4 I3 I2 I1 I0
// REGISTER CODES : R0 : 000, R1 : 001, R2 : 010, R3 : 011, R4 : 100, R5 : 101, ACC : 110
//INSTRUCTIONS  
// 000 <REG_CODE> 000 : CLEAR REGISTER 
// 000 XXX 001 : CLEAR REGISTER BANK
// 001 <REG_CODE> XXX  : MOVE EXTERNAL DATA TO REGISTER
// 010 <REG_CODE> XXX : PUBLISH DATA OF REGISTER
// 011 <REG_CODE_1> <REG_CODE_2> : COPY DATA FROM REGISTER 1 TO REGISTER 2
// 100 <REG_CODE_1> <REG_CODE_2> : MOVE DATA FROM REGISTER 1 TO REGISTER 2
// 101 <REG_CODE_1> <REG_CODE_2 : ADD REGISTER 1 AND REGISTER 2 AND STORE IN REGISTER 1
// 110 <REG_CODE_1> <REG_CODE_2> : SUBTRACT REGISTER 1 FROM REGISTER 2 AND STORE IN REGISTER 1  

module Processor(clk,init,ext_instr,data_input,data_output,databus,timestate,ld_reg,oe_reg,rst_reg);

    input clk,init;
    input [8:0] ext_instr;
    input [7:0] data_input;
    output [7:0] data_output;
    wire [8:0] instruction;
    output [7:0] databus;
    wire w;
    wire [7:0] acc_addsub, dr_addsub;
    wire din_en, dout_en, clr_sg, oe_addsub, mode_addsub;
    output wire [4:0] timestate;
    output wire [5:0] ld_reg,oe_reg,rst_reg;
    wire [7:0] d1,d2,d3;
    wire rst_acc,ld_acc,oe_acc, ld_dr, ld_ir;
    
    bufif1 inbuf7(databus[7],data_input[7],din_en);
    bufif1 inbuf6(databus[6],data_input[6],din_en);
    bufif1 inbuf5(databus[5],data_input[5],din_en);
    bufif1 inbuf4(databus[4],data_input[4],din_en);
    bufif1 inbuf3(databus[3],data_input[3],din_en);
    bufif1 inbuf2(databus[2],data_input[2],din_en);
    bufif1 inbuf1(databus[1],data_input[1],din_en);
    bufif1 inbuf0(databus[0],data_input[0],din_en);
    
    bufif1 outbuf7(data_output[7],databus[7],dout_en);
    bufif1 outbuf6(data_output[6],databus[6],dout_en);
    bufif1 outbuf5(data_output[5],databus[5],dout_en);
    bufif1 outbuf4(data_output[4],databus[4],dout_en);
    bufif1 outbuf3(data_output[3],databus[3],dout_en);
    bufif1 outbuf2(data_output[2],databus[2],dout_en);
    bufif1 outbuf1(data_output[1],databus[1],dout_en);
    bufif1 outbuf0(data_output[0],databus[0],dout_en);
    or g1(w,clr_sg,init);
    StateGenerator sg(w,clk,timestate);
    RegisterBank rbank(databus,ld_reg,oe_reg,clk,rst_reg);
    Accumulator acc(databus,acc_addsub,databus,clk,rst_acc,ld_acc,oe_acc);
    DataRegister dr(databus,dr_addsub,clk,ld_dr);
    ADD_SUB addsum(acc_addsub,dr_addsub,databus,mode_addsub,oe_addsub);
    InstructionRegister ir(ext_instr,instruction,clk,ld_ir);
    
    DCD_38 ir_dcd_1(instruction[8:6],d1);
    DCD_38 ir_dcd_2(instruction[5:3],d2);
    DCD_38 ir_dcd_3(instruction[2:0],d3);
    
    assign ld_ir = timestate[0];
    assign clr_sg = (timestate[2]&(d1[0]|d1[1]|d1[2]|d1[3]))|(timestate[3]&d1[4])|(timestate[4]&(d1[5]|d1[6]));
    assign din_en = timestate[1]&d1[1];
    assign dout_en = timestate[1]&d1[2];
    assign mode_addsub = timestate[2]&d1[6];
    assign oe_addsub = timestate[3]&(d1[5]|d1[6]);
    assign ld_dr = timestate[2]&(d1[5]|d1[6]);
    assign rst_acc = (timestate[1]&d1[0]&d3[0]&d2[6])|(timestate[2]&d1[4]&d2[6]);
    assign ld_acc = timestate[1]&((d1[1]&d2[6])|(d3[6]&(d1[3]|d1[4]))|d1[5]|d1[6]);
    assign oe_acc = timestate[1]&d1[2]&d2[6];
    
    assign ld_reg[0]=(timestate[1]&d1[1]&d2[0])|(timestate[1]&(d1[3]|d1[4])&d3[0])|(timestate[3]&(d1[5]|d1[6])&d2[0]);
    assign ld_reg[1]=(timestate[1]&d1[1]&d2[1])|(timestate[1]&(d1[3]|d1[4])&d3[1])|(timestate[3]&(d1[5]|d1[6])&d2[1]);
    assign ld_reg[2]=(timestate[1]&d1[1]&d2[2])|(timestate[1]&(d1[3]|d1[4])&d3[2])|(timestate[3]&(d1[5]|d1[6])&d2[2]);
    assign ld_reg[3]=(timestate[1]&d1[1]&d2[3])|(timestate[1]&(d1[3]|d1[4])&d3[3])|(timestate[3]&(d1[5]|d1[6])&d2[3]);
    assign ld_reg[4]=(timestate[1]&d1[1]&d2[4])|(timestate[1]&(d1[3]|d1[4])&d3[4])|(timestate[3]&(d1[5]|d1[6])&d2[4]);
    assign ld_reg[5]=(timestate[1]&d1[1]&d2[5])|(timestate[1]&(d1[3]|d1[4])&d3[5])|(timestate[3]&(d1[5]|d1[6])&d2[5]);
    
    assign oe_reg[0]=(timestate[1]&d1[2]&d2[0])|(timestate[1]&(d1[3]|d1[4])&d2[0])|((d1[5]|d1[6])&((timestate[1]&d2[0])|(timestate[2]&d3[0])));
    assign oe_reg[1]=(timestate[1]&d1[2]&d2[1])|(timestate[1]&(d1[3]|d1[4])&d2[1])|((d1[5]|d1[6])&((timestate[1]&d2[1])|(timestate[2]&d3[1])));
    assign oe_reg[2]=(timestate[1]&d1[2]&d2[2])|(timestate[1]&(d1[3]|d1[4])&d2[2])|((d1[5]|d1[6])&((timestate[1]&d2[2])|(timestate[2]&d3[2])));
    assign oe_reg[3]=(timestate[1]&d1[2]&d2[3])|(timestate[1]&(d1[3]|d1[4])&d2[3])|((d1[5]|d1[6])&((timestate[1]&d2[3])|(timestate[2]&d3[3])));
    assign oe_reg[4]=(timestate[1]&d1[2]&d2[4])|(timestate[1]&(d1[3]|d1[4])&d2[4])|((d1[5]|d1[6])&((timestate[1]&d2[4])|(timestate[2]&d3[4])));
    assign oe_reg[5]=(timestate[1]&d1[2]&d2[5])|(timestate[1]&(d1[3]|d1[4])&d2[5])|((d1[5]|d1[6])&((timestate[1]&d2[5])|(timestate[2]&d3[5])));
    
    assign rst_reg[0]=(timestate[1]&d1[0]&(d3[1]|d2[0]))|(timestate[2]&d1[4]&d2[0]);
    assign rst_reg[1]=(timestate[1]&d1[0]&(d3[1]|d2[1]))|(timestate[2]&d1[4]&d2[1]);
    assign rst_reg[2]=(timestate[1]&d1[0]&(d3[1]|d2[2]))|(timestate[2]&d1[4]&d2[2]);
    assign rst_reg[3]=(timestate[1]&d1[0]&(d3[1]|d2[3]))|(timestate[2]&d1[4]&d2[3]);
    assign rst_reg[4]=(timestate[1]&d1[0]&(d3[1]|d2[4]))|(timestate[2]&d1[4]&d2[4]);
    assign rst_reg[5]=(timestate[1]&d1[0]&(d3[1]|d2[5]))|(timestate[2]&d1[4]&d2[5]);
   
endmodule
