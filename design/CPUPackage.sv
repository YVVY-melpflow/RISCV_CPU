package CPUPackage;
  typedef enum logic [6:0] {
    E_OPC_OPIMM = 7'b0010011,
    E_OPC_OP    = 7'b0110011,
    E_OPC_LUI   = 7'b0110111
  } opcode_e;

  typedef enum logic [1:0] {
    E_ALUMUX_RS2  ,
    E_ALUMUX_SHAMT,
    E_ALUMUX_IMM
  } alumux_sel_e;

  typedef enum logic [3:0] {
    E_ALU_ADD ,
    E_ALU_SUB ,
    E_ALU_SLL ,
    E_ALU_SLT ,
    E_ALU_SLTU,
    E_ALU_XOR ,
    E_ALU_SRL ,
    E_ALU_SRA ,
    E_ALU_OR  ,
    E_ALU_AND
  } alu_ctrl_e;

  typedef enum logic {
    E_RESULT_ALU,
    E_RESULT_LUI
  } result_sel_e;
endpackage
