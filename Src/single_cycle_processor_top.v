`timescale 1ns / 1ps


module single_cycle_processor_top(
 input clk,reset

    );
logic [31:0] pc_in;

 logic [31:0] pc_out;
 logic [31:0] inst;
 

logic [31:0] data_w;
logic [31:0] data1,data2;

logic branch,mem_rd,mem2reg,mem_write,alu_src,reg_write,regdst;
logic [1:0] alu_op;
logic [31:0] immout;

logic [31:0] alu_in;
logic [31:0] alu_out;
logic zero;
logic [3:0] alu_ctrl;
logic [31:0] dmem_out;
logic [31:0] adder_out;
logic c;
logic [31:0] addshift_out;
 // program counter
 program_counter pc (.mux_out(pc_in),.clk(clk),.reset(reset),.pc_out(pc_out)); 
 
 // instruction memory
 instruction_mem inst0 (.pc_out(pc_out),.inst(inst));
 
 // register file

register_file reg_f (.inst (inst),.write_en(reg_write),.clk(clk),.reset(reset),.data_w(data_w),.data1(data1),.data2(data2)); 
// control unit

control_unit con_u (.inst (inst),.branch(branch),.mem_rd(mem_rd),.mem2reg(mem2reg),.mem_write(mem_write),.alu_src(alu_src),.reg_write(reg_write),.alu_op(alu_op),.regdst(regdst));
 
 // immsdiate register
 
 immediate_gene imm_g (.inst(inst),.immout(immout));
 // mux2x1 alu select
 
 mux2x1 alu_s (.A(data2),.B(immout),.sel(alu_src), .Y(alu_in));
 // alu control
  alu_control  alu_c (.inst(inst),.alu_op(alu_op),.alu_ctrl(alu_ctrl)); 
   
   // alu unit 
   
  alu alu_u (.alu_ctrl (alu_ctrl),.data1(data1),.data2(alu_in),.alu_out(alu_out),.zero(zero));
  // data memory
    data_memory d_mem (.alu_out(alu_out),.data2(data2),.mem_write(mem_write),.mem_read(mem_rd),.clk(clk),.reset(reset),.dmem_out(dmem_out));
  
  //  data select from data memory
 mux2x1 data_s (.A(alu_out),.B(dmem_out),.sel(mem2reg),.Y(data_w));
 
  // pc adder 4
  
  Adder pc_adder(.A(pc_out),.B(32'd4),.sum(adder_out));
  
  // shift adder for immediate 
    Adder shift_add(.A(pc_out),.B(immout),.sum(addshift_out));
    // and gate used for pc select
    
    and_gate a0(.a(branch),.b(zero),.c(c));
    
    
    // 2x1 mux for select for pc
    
    mux2x1 pc_s (.A(adder_out),.B(addshift_out),.sel(c),.Y(pc_in)); 
    
    
  

  
endmodule
