package CPUPackage;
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
endpackage
