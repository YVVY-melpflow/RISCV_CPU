module decoder
  import CPUPackage::*;
(
  input  logic [31:0] i_instData,
  // Register index
  output logic [ 4:0] o_rs1     ,
  output logic [ 4:0] o_rs2     ,
  output logic [ 4:0] o_rd      ,
  // Data
  output logic [11:0] o_imm12   ,
  output logic [ 4:0] o_shamt   ,
  output logic [31:0] o_upimm   ,
  // Selector for mux
  output alumux_sel_e o_muxSel  ,
  // Selector for ALU
  output alu_ctrl_e   o_aluCtrl ,
  // Selector for result
  output result_sel_e o_resSel
);
  logic [2:0] w_funct3;
  assign w_funct3 = i_instData[14:12];

  // Register index
  assign o_rs1    = i_instData[19:15];
  assign o_rs2    = i_instData[24:20];
  assign o_rd     = i_instData[11: 7];
  // Data
  assign o_upimm  = {i_instData[31:12], 12'h0};
  assign o_imm12  = i_instData[31:20];
  assign o_shamt  = i_instData[24:20];

  // Selector for mux
  always @(i_instData or w_funct3) begin
    if (i_instData[6:0] == E_OPC_OPIMM && w_funct3[1:0] == 2'b01) begin
      o_muxSel = E_ALUMUX_SHAMT;
    end else if (i_instData[6:0] == E_OPC_OPIMM) begin
      o_muxSel = E_ALUMUX_IMM;
    end else if (i_instData[6:0] == E_OPC_OP   ) begin
      o_muxSel = E_ALUMUX_RS2;
    end
  end

  // ALU Ctrl
  always @(i_instData or w_funct3) begin
    if (i_instData[6:0] == E_OPC_OPIMM) begin
      case (w_funct3)
        3'b000 : o_aluCtrl = E_ALU_ADD ;
        3'b001 : o_aluCtrl = E_ALU_SLL ;
        3'b010 : o_aluCtrl = E_ALU_SLT ;
        3'b011 : o_aluCtrl = E_ALU_SLTU;
        3'b100 : o_aluCtrl = E_ALU_XOR ;
        3'b101 : o_aluCtrl = alu_ctrl_e'((i_instData[30] == 1'b1) ? E_ALU_SRA : E_ALU_SRL);
        3'b110 : o_aluCtrl = E_ALU_OR  ;
        3'b111 : o_aluCtrl = E_ALU_AND ;
      endcase
    end else if (i_instData[6:0] == E_OPC_OP) begin
      case (w_funct3)
        3'b000 : o_aluCtrl = alu_ctrl_e'(i_instData[30] ? E_ALU_SUB : E_ALU_ADD);
        3'b001 : o_aluCtrl = E_ALU_SLL ;
        3'b010 : o_aluCtrl = E_ALU_SLT ;
        3'b011 : o_aluCtrl = E_ALU_SLTU;
        3'b100 : o_aluCtrl = E_ALU_XOR ;
        3'b101 : o_aluCtrl = alu_ctrl_e'(i_instData[30] ? E_ALU_SRA : E_ALU_SRL);
        3'b110 : o_aluCtrl = E_ALU_OR  ;
        3'b111 : o_aluCtrl = E_ALU_AND ;
      endcase
    end
  end

  // Selector for result
  always @(i_instData) begin
    if (i_instData[6:0] == E_OPC_LUI) begin
      o_resSel = E_RESULT_LUI;
    end else begin
      o_resSel = E_RESULT_ALU;
    end
  end

endmodule