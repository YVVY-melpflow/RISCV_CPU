module ResultMux
  import CPUPackage::*;
(
  input  logic [31:0] i_aluout,
  input  logic [31:0] i_upimm ,
  input  result_sel_e i_resSel,
  output logic [31:0] o_out
);

  assign o_out = (i_resSel == E_RESULT_LUI) ? i_upimm : i_aluout;

endmodule