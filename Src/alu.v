`timescale 1ns / 1ps

module alu(
input [3:0] alu_ctrl,
input [31:0] data1,data2,
output reg [31:0] alu_out,
output zero
);
assign zero = (alu_out==0);
always@ (*)
 
  case(alu_ctrl)
  4'd0: alu_out= data1&data2;
  4'd1: alu_out= data1|data2;
  4'd2: alu_out= data1+data2;
  4'd6: alu_out= data1-data2;
  4'd7: alu_out= (data1<data2)? 0:1;
  4'd8: alu_out= (data1<<data2[4:0]);
  4'd12: alu_out= ~(data1|data2);
  default: alu_out = 0;
  endcase
  
  endmodule