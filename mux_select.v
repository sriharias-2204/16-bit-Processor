`timescale 1ns/1ps

// SRI HARI A S

module mux_select(
  input [7:0] Rout,
  input Gout, DINout,
  input [15:0] IMM, G,
  input [15:0] R0,R1,R2,R3,R4,R5,R6,R7,
  output reg [15:0] BusWires
);
always @(*) begin
  BusWires = 0;
  if(DINout) BusWires = IMM;
  else if(Gout) BusWires = G;
  else case(Rout)
    8'b00000001: BusWires=R7;
    8'b00000010: BusWires=R6;
    8'b00000100: BusWires=R5;
    8'b00001000: BusWires=R4;
    8'b00010000: BusWires=R3;
    8'b00100000: BusWires=R2;
    8'b01000000: BusWires=R1;
    8'b10000000: BusWires=R0;
  endcase
end
endmodule


