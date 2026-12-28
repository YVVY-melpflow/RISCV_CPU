module ALU (
  input  logic [31:0] i_inA   ,
  input  logic [31:0] i_inB   ,
  input  logic [ 2:0] i_funct3,
  input  logic        i_srasub,
  output logic [31:0] o_out
);

  always_comb begin
    casez ({i_funct3, i_srasub})
      4'b0000  : o_out = i_inA + i_inB; // ADD
      4'b0001  : o_out = i_inA - i_inB; // SUB
      4'b001?  : o_out = i_inA << i_inB[4:0]; // SLL
      4'b010?  : o_out = (  $signed(i_inA) <   $signed(i_inB)) ? 32'h1 : 32'h0; // SLT
      4'b011?  : o_out = ($unsigned(i_inA) < $unsigned(i_inB)) ? 32'h1 : 32'h0; // SLTU
      4'b100?  : o_out = i_inA ^ i_inB; // XOR
      4'b1010  : o_out = i_inA >> i_inB[4:0]; // SRL
      4'b1011  : o_out = $signed(i_inA) >>> i_inB[4:0]; // SRA
      4'b110?  : o_out = i_inA | i_inB; // OR
      4'b111?  : o_out = i_inA & i_inB; // AND
      default : o_out = 'x; // 到達しないはずの条件
    endcase
  end

endmodule