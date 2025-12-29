`timescale 1ns/1ps

// SRI HARI A S

module proc_tb;

reg [24:0] DIN;
reg Resetn, Clock, Run;
wire Done;
wire [15:0] BusWires;
wire [15:0] R0,R1,R2,R3,R4,R5,R6,R7;

proc uut(.DIN(DIN),.Resetn(Resetn),.Clock(Clock),.Run(Run),.Done(Done),.BusWires(BusWires),.R0(R0),.R1(R1),.R2(R2),.R3(R3),.R4(R4),.R5(R5),.R6(R6),.R7(R7));

always #5 Clock = ~Clock;

task issue;
 input [24:0] instr;
 begin
   DIN = instr;
   Run = 1;
   @(posedge Clock);
   Run = 0;
   wait(Done);
   @(posedge Clock);
 end
endtask

initial begin
  Clock = 0;
  Resetn = 0;
  Run = 0;
  DIN = 0;

  #20 Resetn = 1;

  // R1 = 10
  issue({3'b001, 3'b001, 3'b000, 16'd10});

  // R2 = 3
  issue({3'b001, 3'b010, 3'b000, 16'd3});

  // R1 = R1 + R2 => 13
  issue({3'b010, 3'b001, 3'b010, 16'd0});

  // R2 = R2 - R1 => 3 - 13 = -10
  issue({3'b011, 3'b010, 3'b001, 16'd0});

  #20;
  $display("R1 = %d", R1);
  $display("R2 = %d", R2);
  $display("R3 = %d", R3);
  $display("Bus = %d", BusWires);

  $finish;
end

endmodule



