module ALU 
  import CPUPackage::*;
(
  input  logic [31:0] i_inA    ,
  input  logic [31:0] i_inB    ,
  input  alu_ctrl_e   i_aluCtrl,
  output logic [31:0] o_out
);

  always @(i_inA or i_inB or i_aluCtrl) begin
    case (i_aluCtrl)
      E_ALU_ADD  : o_out = i_inA +  i_inB;
      E_ALU_SUB  : o_out = i_inA -  i_inB;
      E_ALU_XOR  : o_out = i_inA ^  i_inB;
      E_ALU_OR   : o_out = i_inA |  i_inB;
      E_ALU_AND  : o_out = i_inA &  i_inB;
      E_ALU_SLL  : o_out = i_inA << i_inB[4:0];
      E_ALU_SRL  : o_out = i_inA >> i_inB[4:0];
      E_ALU_SRA  : o_out = $signed(i_inA) >>> i_inB[4:0];
      E_ALU_SLT  : o_out = (  $signed(i_inA) <   $signed(i_inB)) ? 32'h1 : 32'h0;
      E_ALU_SLTU : o_out = ($unsigned(i_inA) < $unsigned(i_inB)) ? 32'h1 : 32'h0;
      default    : o_out = 'x; // 到達しないはずの条件
    endcase
  end

endmodule