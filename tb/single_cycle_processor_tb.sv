`timescale 1ns / 1ps


module single_cycle_processor_tb;
logic clk,reset;

single_cycle_processor_top uut(.clk(clk),.reset(reset));


initial clk=1'b0;

always #10 clk=~clk;
initial
begin
reset=1'b1;
#60
reset=1'b1;
#60
reset=1'b0;
#200;
end


endmodule
