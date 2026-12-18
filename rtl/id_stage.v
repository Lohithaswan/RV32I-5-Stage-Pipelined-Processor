module id_stage(
    input wire clk,

    input wire [31:0] instr,

    input wire wb_regwrite,
    input wire [4:0] wb_rd,
    input wire [31:0] wb_data,

    output wire [31:0] rd1,
    output wire [31:0] rd2,

    output wire [31:0] imm_ext,

    output wire reg_write,
    output wire alu_src,
    output wire mem_write,
    output wire branch,
    output wire jump,

    output wire [1:0] result_src,
    output wire [3:0] alu_ctrl
);
wire [1:0] alu_op;
wire [4:0] rs1;
wire [4:0] rs2;
wire [4:0] rd;
wire [2:0] funct3;
wire [6:0] funct7;
wire [6:0] opcode;

assign opcode = instr[6:0];
assign rd     = instr[11:7];
assign funct3 = instr[14:12];
assign rs1    = instr[19:15];
assign rs2    = instr[24:20];
assign funct7 = instr[31:25];

main_decoder u_main_decoder(
    .opcode(opcode),

    .reg_write(reg_write),
    .alu_src(alu_src),
    .mem_write(mem_write),
    .branch(branch),
    .jump(jump),

    .result_src(result_src),
    .alu_op(alu_op)
);
alu_decoder u_alu_decoder(

    .alu_op(alu_op),
    .funct3(funct3),
    .funct7(funct7),

    .alu_ctrl(alu_ctrl)
);
regfile u_regfile(
    .clk(clk),
    .we(wb_regwrite),

    .rs1_addr(rs1),
    .rs2_addr(rs2),

    .rd_addr(wb_rd),

    .write_data(wb_data),

    .read_data1(rd1),
    .read_data2(rd2)
);
imm_gen u_imm_gen(
    .instr(instr),
    .imm_ext(imm_ext)
);
endmodule
