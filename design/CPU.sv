module myCPU (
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
  logic        w_selShamt;
  logic        w_selrs2  ;
  logic [ 2:0] w_funct3  ;
  logic        w_aShift  ;

  // immExtender / ALUMux
  logic [31:0] w_imm32   ;
  logic [31:0] w_ALUinB  ;

  // Register / ALU
  logic [31:0] w_rs1Data ;
  logic [31:0] w_rs2Data ;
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
    .o_selrs2   (w_selrs2  ),
    .o_selShamt (w_selShamt),
    .o_funct3   (w_funct3  ),
    .o_aShift   (w_aShift  )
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
    .i_selrs2   (w_selrs2  ),
    .i_selShamt (w_selShamt),
    .i_rs2Data  (w_rs2Data ),
    .i_shamt    (w_shamt   ),
    .i_imm32    (w_imm32   ),
    .o_out      (w_ALUinB  )
  );

  ALU u_ALU (
    .i_inA      (w_rs1Data ),
    .i_inB      (w_ALUinB  ),
    .i_funct3   (w_funct3  ),
    .i_aShift   (w_aShift  ),
    .o_out      (w_result  )
  );
endmodule