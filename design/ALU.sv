module ALU (
  input  logic [31:0] i_inA,
  input  logic [31:0] i_inB,
  input  logic [ 2:0] i_funct3,
  output logic [31:0] o_out
);

  always_comb begin
    case (i_funct3)
      3'b000  : o_out = i_inA + i_inB; // ADDI
      3'b010  : o_out = (  $signed(i_inA) <   $signed(i_inB)) ? 32'h1 : 32'h0; // SLTI
      3'b011  : o_out = ($unsigned(i_inA) < $unsigned(i_inB)) ? 32'h1 : 32'h0; // SLTIU
      3'b100  : o_out = i_inA ^ i_inB; // XORI
      3'b110  : o_out = i_inA | i_inB; // ORI
      3'b111  : o_out = i_inA & i_inB; // ANDI
      default : o_out = 'x; // 到達しないはずの条件
    endcase
  end

endmodule