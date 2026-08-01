`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/13/2026 04:07:02 PM
// Design Name: 
// Module Name: mux2x1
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


module mux2x1 #(parameter  WIDTH=32)(
input  wire [WIDTH-1:0] A,B,
input  sel,
output reg [WIDTH-1:0] Y
);

always @(*)
begin
 Y=sel?B:A;
end

  
    
endmodule
