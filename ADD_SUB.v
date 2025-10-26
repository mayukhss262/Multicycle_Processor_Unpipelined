`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.02.2025 12:33:39
// Design Name: 
// Module Name: ADD_SUB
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
// mode=1 : SUB , mode=0 : ADD

module ADD_SUB(a,b,outval,mode,out_en);

    input [7:0] a,b;
    input out_en; 
    output [7:0] outval;
    wire [7:0] res;
    input mode;
    
    wire [7:0] w,c;
    
    xor g7(w[7],b[7],mode);
    xor g6(w[6],b[6],mode);
    xor g5(w[5],b[5],mode);
    xor g4(w[4],b[4],mode);
    xor g3(w[3],b[3],mode);
    xor g2(w[2],b[2],mode);
    xor g1(w[1],b[1],mode);
    xor g0(w[0],b[0],mode);
    
    FullAdder fa7(a[7],w[7],c[6],res[7],c[7]);
    FullAdder fa6(a[6],w[6],c[5],res[6],c[6]);
    FullAdder fa5(a[5],w[5],c[4],res[5],c[5]);
    FullAdder fa4(a[4],w[4],c[3],res[4],c[4]);
    FullAdder fa3(a[3],w[3],c[2],res[3],c[3]);
    FullAdder fa2(a[2],w[2],c[1],res[2],c[2]);
    FullAdder fa1(a[1],w[1],c[0],res[1],c[1]);
    FullAdder fa0(a[0],w[0],mode,res[0],c[0]);
    
    bufif1 b7(outval[7],res[7],out_en);
    bufif1 b6(outval[6],res[6],out_en);
    bufif1 b5(outval[5],res[5],out_en);
    bufif1 b4(outval[4],res[4],out_en);
    bufif1 b3(outval[3],res[3],out_en);
    bufif1 b2(outval[2],res[2],out_en);
    bufif1 b1(outval[1],res[1],out_en);
    bufif1 b0(outval[0],res[0],out_en);
    
endmodule
