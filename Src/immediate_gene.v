`timescale 1ns / 1ps



module immediate_gene(

  input [31:0]inst,
  output reg [31:0] immout
  );
  wire [6:0]opcode;
  reg a;
  assign opcode= inst[6:0];
  always @ (inst)
  begin
    case (opcode)
  7'b0010011: // opcode for addi instruction
  begin
      immout =  {{20{inst[31]}},
 
                 inst[31:20]};
  end
  7'b0000011: // opcode for lb instruction
  begin
      
              immout =
              {
                  {20{inst[31]}},
  
                  inst[31:20]
              };
  end
  
  7'b0100011: // opcode for sb instruction
  begin    
     immout =
              {
                  {20{inst[31]}},
  
                  inst[31:25],
  
                  inst[11:7]
              };
  end
  7'b1100011: // opcode for bne instruction
  begin
      immout =
            {
                {19{inst[31]}},

                inst[31],

                inst[7],

                inst[30:25],

                inst[11:8],

                1'b0
            };   
  end
  default:
    begin
    immout=32'b0;
    end
  endcase
  end
  
endmodule
