module myCPU
  import CPUPackage::*;
(
  input  logic        i_clock   ,
  input  logic        i_resetn  ,
  input  logic [31:0] i_instData,
  output logic [31:0] o_instAddr
);

  // Decoder
  logic [ 4:0] w_rs1     ;
  logic [ 4:0] w_rs2     ;
  logic [ 4:0] w_rd      ;
  logic [11:0] w_imm12   ;
  logic [ 4:0] w_shamt   ;
  logic [31:0] w_upimm   ;
  alumux_sel_e w_muxSel  ;
  alu_ctrl_e   w_aluCtrl ;
  result_sel_e w_resSel  ;

  // immExtender / ALUMux
  logic [31:0] w_imm32   ;
  logic [31:0] w_ALUinB  ;

  // Register / ALU
  logic [31:0] w_rs1Data ;
  logic [31:0] w_rs2Data ;
  logic [31:0] w_aluout  ;
  logic [31:0] w_result  ;

  ProgramCounter u_ProgramCounter (
    .i_clock    (i_clock   ),
    .i_resetn   (i_resetn  ),
    .o_PC       (o_instAddr)
  );

  decoder u_decoder (
    .i_instData (i_instData),
    .o_rs1      (w_rs1     ),
    .o_rs2      (w_rs2     ),
    .o_rd       (w_rd      ),
    .o_imm12    (w_imm12   ),
    .o_shamt    (w_shamt   ),
    .o_upimm    (w_upimm   ),
    .o_muxSel   (w_muxSel  ),
    .o_aluCtrl  (w_aluCtrl ),
    .o_resSel   (w_resSel  )
  );

  registerFile u_registerFile (
    .i_clock    (i_clock   ),
    .i_resetn   (i_resetn  ),
    .i_rs1Index (w_rs1     ),
    .i_rs2Index (w_rs2     ),
    .i_rdIndex  (w_rd      ),
    .i_writeData(w_result  ),
    .o_rs1Data  (w_rs1Data ),
    .o_rs2Data  (w_rs2Data )
  );

  immExtender u_immExtender (
    .i_imm12    (w_imm12   ),
    .o_imm32    (w_imm32   )
  );

  ALUMux u_ALUMux (
    .i_muxSel   (w_muxSel  ),
    .i_rs2Data  (w_rs2Data ),
    .i_shamt    (w_shamt   ),
    .i_imm32    (w_imm32   ),
    .o_out      (w_ALUinB  )
  );

  ALU u_ALU (
    .i_inA      (w_rs1Data ),
    .i_inB      (w_ALUinB  ),
    .i_aluCtrl  (w_aluCtrl ),
    .o_out      (w_aluout  )
  );

  ResultMux u_ResultMux (
    .i_aluout   (w_aluout  ),
    .i_upimm    (w_upimm   ),
    .i_resSel   (w_resSel  ),
    .o_out      (w_result  )
  );
endmodule