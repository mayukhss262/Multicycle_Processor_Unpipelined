`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.02.2025 13:12:52
// Design Name: 
// Module Name: StateGenerator_TB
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


module StateGenerator_TB();
    reg clr=1;
    reg clk=0; 
    wire [4:0] state;
    
    StateGenerator dut(clr,clk,state);
    
    always #2 clk=~clk;
    initial begin
    #5 clr=0;
    #50 clr=1;
    #10 clr=0;
    #20 $finish;
    end
endmodule
