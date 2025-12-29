`timescale 1ns/1ps

// SRI HARI A S

module instr_reg (
    input Clock,
    input IRin,
    input [24:0] DIN,
    output reg [8:0] IR,
    output reg [15:0] IMM
);
always @(posedge Clock)
  if (IRin) begin
    IR  <= DIN[24:16];   // opcode + X + Y
    IMM <= DIN[15:0];    // full 16-bit data
  end
endmodule

