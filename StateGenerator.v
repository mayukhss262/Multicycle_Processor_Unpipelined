`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.02.2025 13:04:34
// Design Name: 
// Module Name: StateGenerator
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


module StateGenerator(clr,clk,state);
    input clr,clk;
    output [4:0] state;
    wire [2:0] count;
    wire x,w;
    Mod5_UpCounter cntr(clk,clr,count);
    DCD_24 decoder({count[1],count[0]},{state[3],state[2],state[1],x});
    and g1(state[4],x,count[2]);
    not g2(w,count[2]);
    and g3(state[0],w,x);
endmodule
