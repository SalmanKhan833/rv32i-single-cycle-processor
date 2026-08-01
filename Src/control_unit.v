`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/14/2026 09:44:31 AM
// Design Name: 
// Module Name: control_unit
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


module control_unit(
input [31:0] inst,
output reg branch,mem_rd,mem2reg,mem_write,alu_src,reg_write,regdst,
output reg [1:0] alu_op
    );
always @(*)
begin
    branch    = 1'b0;
    mem_rd    = 1'b0;
    mem2reg   = 1'b0;
    mem_write = 1'b0;
    alu_src   = 1'b0;
    reg_write = 1'b0;
    regdst    = 1'b0;
    alu_op    = 2'b00;

case(inst[6:0])
 // R-type: ADD, SUB, AND, OR
       7'b0110011:
       begin
           branch    = 1'b0;
           mem_rd    = 1'b0;
           mem2reg   = 1'b0;
           mem_write = 1'b0;
           alu_src   = 1'b0;
           reg_write = 1'b1;
           regdst    = 1'b1;
           alu_op    = 2'b10;
       end   
  // Load word: LW
 7'b0000011:
 begin
  branch    = 1'b0;
  mem_rd    = 1'b1;
  mem2reg   = 1'b1;
  mem_write = 1'b0;
  alu_src   = 1'b1;
  reg_write = 1'b1;
  regdst    = 1'b0;
  alu_op    = 2'b00;
    end  
    // Store word: SW
 7'b0100011:
  begin
   branch    = 1'b0;
   mem_rd    = 1'b0;
   mem2reg   = 1'b0;
   mem_write = 1'b1;
   alu_src   = 1'b1;
   reg_write = 1'b0;
   regdst    = 1'b0;
   alu_op    = 2'b00;
    end    
  
  // I-type ALU: ADDI and SLLI
   7'b0010011:
   begin
  branch    = 1'b0;
  mem_rd    = 1'b0;
  mem2reg   = 1'b0;
  mem_write = 1'b0;
  alu_src   = 1'b1;
 reg_write = 1'b1;
regdst    = 1'b0;
 alu_op    = 2'b11;
     end
        
   
 7'b1100011:  // beq word
   begin
    branch=1'b1;
    mem_rd=1'b0;
    mem2reg=1'b0;
    mem_write=1'b0;
    alu_src=1'b0;
    reg_write=1'b0;
    alu_op=2'b01;
       regdst=1'b0;
   end   
   // Branch equal: BEQ
 7'b1100011:
 begin
 branch   = 1'b1;
  mem_rd  = 1'b0;
  mem2reg = 1'b0;
 mem_write = 1'b0;
  alu_src   = 1'b0;
  reg_write = 1'b0;
  regdst    = 1'b0;
  alu_op    = 2'b01;
    end
   endcase
   end
endmodule
