module ALUMux (
  input  logic        i_sel  ,
  input  logic [31:0] i_imm32,
  input  logic [ 4:0] i_shamt,
  output logic [31:0] o_out
);

  logic [31:0] w_extShamt;

  assign w_extShamt = {27'h0, i_shamt};
  assign o_out      = i_sel ? w_extShamt : i_imm32;

endmodule