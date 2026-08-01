`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/13/2026 12:40:01 PM
// Design Name: 
// Module Name: register_file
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


module register_file(
input [31:0] inst,
input clk,write_en,reset,
input [31:0] data_w,
output [31:0] data1,data2
    );
  wire [4:0] reg1,reg2,write_reg;
  reg [31:0] regdata [0:31];
  integer i;
  assign reg1=inst[19:15];
  assign reg2=inst[24:20];
  assign write_reg=inst[11:7];
  
  always @(posedge clk or posedge reset)
  begin
  if(reset)
    begin
   for(i=0; i<32;i=i+1)
    regdata[i]<='b0;
   end  
  end 
  always @(negedge clk) 
  begin   
    if(write_en==1'b1&& write_reg!=5'd0)
    regdata[write_reg]<=data_w;

    end
 assign data1=(reg1!=5'b0)?regdata[reg1]:32'b0;
 assign data2=(reg2!=5'b0)?regdata[reg2]:32'b0;
   
 
endmodule
