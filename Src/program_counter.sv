`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/13/2026 11:05:25 AM
// Design Name: 
// Module Name: program_counter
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


module program_counter(
input wire [31:0] mux_out,
 input wire clk, reset,
 output reg [31:0] pc_out

    );
always @( posedge clk or posedge reset)
 begin
 if(reset)
      pc_out<=32'd0;
  else
      pc_out<=mux_out;
      
   end  
    
endmodule
