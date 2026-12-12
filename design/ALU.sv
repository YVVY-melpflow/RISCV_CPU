module ALU (
  input  logic [31:0] i_inA   ,
  input  logic [31:0] i_inB   ,
  input  logic [ 2:0] i_funct3,
  input  logic [ 4:0] i_shamt ,
  input  logic        i_aShift,
  output logic [31:0] o_out
);

  always_comb begin
    casez ({i_funct3, i_aShift})
      4'b000?  : o_out = i_inA + i_inB; // ADDI
      4'b001?  : o_out = i_inA << i_shamt; // SLLI
      4'b010?  : o_out = (  $signed(i_inA) <   $signed(i_inB)) ? 32'h1 : 32'h0; // SLTI
      4'b011?  : o_out = ($unsigned(i_inA) < $unsigned(i_inB)) ? 32'h1 : 32'h0; // SLTIU
      4'b100?  : o_out = i_inA ^ i_inB; // XORI
      4'b1010  : o_out = i_inA >> i_shamt; // SRLI
      4'b1011  : o_out = $signed(i_inA) >>> i_shamt; // SRAI
      4'b110?  : o_out = i_inA | i_inB; // ORI
      4'b111?  : o_out = i_inA & i_inB; // ANDI
      default : o_out = 'x; // 到達しないはずの条件
    endcase
  end

endmodule