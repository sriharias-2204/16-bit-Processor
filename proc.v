`timescale 1ns/1ps

// SRI HARI A S

module proc (DIN, Resetn, Clock, Run, Done, BusWires, R0, R1, R2, R3, R4, R5, R6, R7);
  input [24:0] DIN;
  input Resetn, Clock, Run;
  output Done;
  output [15:0] R0, R1, R2, R3, R4, R5, R6, R7;
  output [15:0] BusWires;
  wire IRin, DINout, Ain, Gout, Gin, AddSub, Done;
  wire [7:0] Rout, Rin;
  wire [1:9] IR;
  wire [15:0] A, G, result;

//  regn_9 reg_IR (DIN, IRin, Clock, IR);
wire [15:0] IMM;
instr_reg IR0(Clock, IRin, DIN, IR, IMM);

  control_unit c_unit(IR, Run, Clock, Resetn, IRin, Rin, Rout, DINout, Ain, Gin, Gout, AddSub, Done);

mux_select mux_unit (.Rout(Rout),.Gout(Gout),.DINout(DINout),.IMM(IMM),.G(G),.R0(R0),.R1(R1),.R2(R2),.R3(R3),.R4(R4),.R5(R5),.R6(R6),.R7(R7),.BusWires(BusWires));


  regn reg_0 (BusWires, Rin[0], Clock, R7);
  regn reg_1 (BusWires, Rin[1], Clock, R6);
  regn reg_2 (BusWires, Rin[2], Clock, R5);
  regn reg_3 (BusWires, Rin[3], Clock, R4);
  regn reg_4 (BusWires, Rin[4], Clock, R3);
  regn reg_5 (BusWires, Rin[5], Clock, R2);
  regn reg_6 (BusWires, Rin[6], Clock, R1);
  regn reg_7 (BusWires, Rin[7], Clock, R0);
  regn reg_A (BusWires, Ain, Clock, A);
  regn reg_G (result, Gin, Clock, G);

  addsub AS (AddSub, A, BusWires, result);

endmodule


