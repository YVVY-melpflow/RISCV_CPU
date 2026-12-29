module ALUMux
  import CPUPackage::*;
  (
  input  logic [31:0] i_rs2Data ,
  input  logic [ 4:0] i_shamt   ,
  input  logic [31:0] i_imm32   ,
  input  alumux_sel_e i_muxSel  ,
  output logic [31:0] o_out
);

  logic [31:0] w_extShamt;

  assign w_extShamt = {27'h0, i_shamt};

  always @(i_rs2Data or w_extShamt or i_imm32 or i_muxSel) begin
    if (i_muxSel == E_ALUMUX_RS2) begin
      o_out = i_rs2Data;
    end else if (i_muxSel == E_ALUMUX_SHAMT) begin
      o_out = w_extShamt;
    end else if (i_muxSel == E_ALUMUX_IMM) begin
      o_out = i_imm32;
    end else begin
      $error("ALU Mux : Illegal selector value");
    end
  end
endmodule