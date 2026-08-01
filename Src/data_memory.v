`timescale 1ns / 1ps



module data_memory (
    input [31:0] alu_out,data2,
    input mem_write, mem_read,clk,reset,
    output reg [31:0] dmem_out
    );
    
 reg [31:0] dmem[0:32];
 integer i;
 initial
  begin
 for(i=0; i<=32; i=i+1)
    begin
     dmem[i]<=32'b0;
     end
 end
 
 always@(negedge clk or posedge reset )
 begin
   if(reset)
   dmem_out<=32'b0;
  else
    if(mem_write==1'b1)
      dmem[alu_out]<=data2;
 end   
 
 always @(alu_out or mem_read)
   begin
    if(mem_read)
        dmem_out=dmem[alu_out];  
  end 
endmodule
