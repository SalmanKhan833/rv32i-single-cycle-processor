`timescale 1ns / 1ps
module alu_control 
  (
  input [1:0] alu_op,
  input [31:0]inst,
  output reg [3:0] alu_ctrl
  );
  wire [2:0]f3;
  wire f7;
  assign f3= inst[14:12];
  assign f7= inst[30];
  always @( *)
     
  begin
  alu_ctrl = 4'b0010;
  //add
    if (alu_op==2'b10 && f7==0 && f3==3'b000)
      alu_ctrl=4'b0010;
   // sub
  else if (alu_op==2'b10  && f7==1 && f3==3'b000)
     alu_ctrl=4'b0110;
     //And
  else if (alu_op==2'b10  && f3==3'b111)
     alu_ctrl=4'b0000;
    //or 
  else if (alu_op==2'b10  && f3==3'b110)
     alu_ctrl=4'b0001;
     
     //beq
  else if (alu_op==2'b01)
      alu_ctrl=4'b0110;
         // lb and sb
   else if (alu_op==2'b00  )
       alu_ctrl=4'b0010;
       //slli
   else if (alu_op==2'b11 && f3==3'b001 )
             alu_ctrl=4'b1000;   
      // ADDI
   else if ( alu_op == 2'b11 && f3 == 3'b000)
           
           alu_ctrl = 4'b0010;
    end
endmodule
