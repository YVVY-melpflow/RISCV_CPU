module decoder (
  input  logic [31:0] i_instData,
  // Register index
  output logic [ 4:0] o_rs1     ,
  output logic [ 4:0] o_rs2     ,
  output logic [ 4:0] o_rd      ,
  // Data
  output logic [11:0] o_imm12   ,
  output logic [ 4:0] o_shamt   ,
  // Selector for mux
  output logic        o_selrs2  ,
  output logic        o_selShamt,
  // Selector for ALU
  output logic [ 2:0] o_funct3  ,
  output logic        o_srasub
);

  // Register index
  assign o_rs1    = i_instData[19:15];
  assign o_rs2    = i_instData[24:20];
  assign o_rd     = i_instData[11: 7];
  // Data
  assign o_imm12  = i_instData[31:20];
  assign o_shamt  = i_instData[24:20];
  // Selector for mux
  assign o_selrs2   = i_instData[5];
  assign o_selShamt = (o_funct3[1:0] == 2'b01);
  // Selector for ALU
  assign o_funct3 = i_instData[14:12];
  assign o_srasub = i_instData[30] & (o_selShamt | o_selrs2); // SRA/SRAI/SUB

endmodule