module ALUMux (
  input  logic        i_selrs2  ,
  input  logic        i_selShamt,
  input  logic [31:0] i_rs2Data ,
  input  logic [ 4:0] i_shamt   ,
  input  logic [31:0] i_imm32   ,
  output logic [31:0] o_out
);

  logic [31:0] w_extShamt;

  assign w_extShamt = {27'h0, i_shamt};
  assign o_out      = i_selrs2   ? i_rs2Data  :
                      i_selShamt ? w_extShamt : i_imm32;

endmodule