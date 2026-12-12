module decoder (
  input  logic [31:0] i_instData,
  output logic [ 4:0] o_rs1     ,
  output logic [ 4:0] o_rd      ,
  output logic [ 2:0] o_funct3  ,
  output logic [11:0] o_imm12   ,
  output logic [ 4:0] o_shamt   ,
  output logic        o_aShift
);

  assign o_rs1    = i_instData[19:15];
  assign o_rd     = i_instData[11: 7];
  assign o_funct3 = i_instData[14:12];
  assign o_imm12  = i_instData[31:20];
  assign o_shamt  = i_instData[24:20];
  assign o_aShift = i_instData[30];

endmodule