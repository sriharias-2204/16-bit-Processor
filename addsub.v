`timescale 1ns/1ps

// SRI HARI A S

module addsub (AddSub, A, B, Result);
  input AddSub;          // 0 for Add, 1 for Subt
  input [15:0] A, B;     
  output [15:0] Result;  
  assign Result = AddSub?(A-B):(A+B);  
endmodule


