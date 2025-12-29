`timescale 1ns/1ps

// SRI HARI A S

module control_unit (IR,Run,Clock,Resetn,IRin,Rin,Rout,DINout,Ain,Gin,Gout,AddSub,Done);
input Run,Resetn,Clock;
input [1:9] IR;
output reg [7:0] Rin,Rout;
output reg DINout,Ain,Gin,Gout,Done,AddSub,IRin;

wire [7:0] Xreg,Yreg;
wire [1:3] I;
wire [1:0] Q;
wire Clear = Done || (~Resetn);
upcount Tstep (Clear, Clock, Q);
assign I = IR[1:3];
dec3to8 decX (IR[4:6], 1'b1, Xreg);
dec3to8 decY (IR[7:9], 1'b1, Yreg);
always @(Q or I or Xreg or Yreg)
  begin
	
    IRin = 1'b0;
    Rout[7:0] = 8'b00000000;
    Rin[7:0] = 8'b00000000;
    DINout = 1'b0;
    Ain = 1'b0;
    Gout = 1'b0;
    Gin = 1'b0;
    Done = 1'b0;

    case (Q)
      2'b00: // store DIN in IR in time step 0
      begin
        IRin = 1'b1; 
      end
      2'b01: 
        case (I)
          3'b000:
          begin
            Rout = Yreg;
            Rin = Xreg;
            Done = 1'b1;
          end
          3'b001:
          begin
            /*DINout = 1'b1;
            Rin = Xreg;
            Done = 1'b1;*/
          end
          3'b010:
          begin
            Rout = Xreg;
            Ain = 1'b1;
          end
          3'b011:
          begin
            Rout = Xreg;
            Ain = 1'b1;
          end
        endcase
      2'b10: 
        case (I)
          3'b001:
          begin
            DINout = 1'b1;
            Rin = Xreg;
            Done = 1'b1;
          end
          3'b010:
          begin
            Rout = Yreg;
            Gin = 1'b1;
            AddSub = 1'b0;
          end
          3'b011:
          begin
            Rout = Yreg;
            Gin = 1'b1;
            AddSub = 1'b1;
          end
        endcase
      2'b11: 
        case (I)
          3'b010:
          begin
            Gout = 1'b1;
            Rin = Xreg;
            Done = 1'b1;
          end
          3'b011:
          begin
            Gout = 1'b1;
            Rin = Xreg;
            Done = 1'b1;
          end
        endcase
    endcase
  end
endmodule



