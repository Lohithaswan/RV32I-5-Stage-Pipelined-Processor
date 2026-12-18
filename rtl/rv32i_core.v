module rv32i_core(
    input wire clk,
    input wire rst
);


// IF STAGE WIRES


wire [31:0] pc_f;
wire [31:0] instr_f;


// IF/ID


wire [31:0] pc_d;
wire [31:0] instr_d;


// ID STAGE


wire [31:0] rd1_d;
wire [31:0] rd2_d;
wire [31:0] imm_ext_d;

wire reg_write_d;
wire mem_write_d;
wire alu_src_d;
wire branch_d;
wire jump_d;

wire [1:0] result_src_d;
wire [3:0] alu_ctrl_d;


// ID/EX


wire [31:0] rd1_e;
wire [31:0] rd2_e;
wire [31:0] imm_ext_e;

wire reg_write_e;
wire mem_write_e;
wire alu_src_e;
wire branch_e;
wire jump_e;

wire [1:0] result_src_e;
wire [3:0] alu_ctrl_e;

wire [4:0] rs1_e;
wire [4:0] rs2_e;
wire [4:0] rd_e;

wire [31:0] pc_e;


// EX


wire [31:0] alu_result_e;
wire [1:0] forward_a;
wire [1:0] forward_b;


// EX/MEM


wire reg_write_m;
wire mem_write_m;

wire [1:0] result_src_m;

wire [31:0] alu_result_m;
wire [31:0] write_data_m;

wire [4:0] rd_m;


// MEM


wire [31:0] read_data_m;


// MEM/WB


wire reg_write_w;

wire [1:0] result_src_w;

wire [31:0] alu_result_w;
wire [31:0] read_data_w;

wire [4:0] rd_w;

// WB

wire [31:0] result_w;

wire [4:0] wb_rd;
wire wb_regwrite;
wire [31:0] wb_data;
// EX stage outputs

wire [31:0] write_data_e;

// HAZARD


wire stall_f;
wire stall_d;
wire flush_e;


wire zero_e;
wire pc_src_e;
wire [31:0] branch_target_e;

assign pc_src_e = branch_e & zero_e;
assign branch_target_e = pc_e + imm_ext_e;

// IF STAGE

if_stage u_if_stage(

    .clk(clk),
    .rst(rst),

    .stall_f(stall_f),

    .pc_src(pc_src_e),
    .branch_target(branch_target_e),

    .pc(pc_f),
    .instr(instr_f)

);

// IF/ID REGISTER


if_id_reg u_if_id_reg(

    .clk(clk),
    .rst(rst),

    .stall_d(stall_d),

    .pc_f(pc_f),
    .instr_f(instr_f),

    .pc_d(pc_d),
    .instr_d(instr_d)

);
// ID STAGE


id_stage u_id_stage(

    .clk(clk),

    .instr(instr_d),

    .wb_regwrite(reg_write_w),
    .wb_rd(rd_w),
    .wb_data(result_w),

    .rd1(rd1_d),
    .rd2(rd2_d),

    .imm_ext(imm_ext_d),

    .reg_write(reg_write_d),
    .mem_write(mem_write_d),

    .alu_src(alu_src_d),
    .branch(branch_d),
    .jump(jump_d),

    .result_src(result_src_d),
    .alu_ctrl(alu_ctrl_d)

);


// ID/EX REGISTER

id_ex_reg u_id_ex_reg(

    .pc_d(pc_d),

    .clk(clk),
    .rst(rst),
    .flush_e(flush_e),

    .reg_write_d(reg_write_d),
    .mem_write_d(mem_write_d),

    .alu_src_d(alu_src_d),
    .branch_d(branch_d),
    .jump_d(jump_d),

    .result_src_d(result_src_d),
    .alu_ctrl_d(alu_ctrl_d),

    .rd1_d(rd1_d),
    .rd2_d(rd2_d),

    .imm_ext_d(imm_ext_d),

    .rs1_d(instr_d[19:15]),
    .rs2_d(instr_d[24:20]),
    .rd_d(instr_d[11:7]),

    .reg_write_e(reg_write_e),
    .mem_write_e(mem_write_e),

    .alu_src_e(alu_src_e),
    .branch_e(branch_e),
    .jump_e(jump_e),

    .result_src_e(result_src_e),
    .alu_ctrl_e(alu_ctrl_e),

    .rd1_e(rd1_e),
    .rd2_e(rd2_e),

    .imm_ext_e(imm_ext_e),

    .rs1_e(rs1_e),
    .rs2_e(rs2_e),
    .rd_e(rd_e),
    .pc_e(pc_e)

);
forwarding_unit u_forwarding(

    .rs1_e(rs1_e),
    .rs2_e(rs2_e),

    .rd_m(rd_m),
    .rd_w(rd_w),

    .reg_write_m(reg_write_m),
    .reg_write_w(reg_write_w),

    .forward_a(forward_a),
    .forward_b(forward_b)

);
hazard_unit u_hazard(

    .rs1_d(instr_d[19:15]),
    .rs2_d(instr_d[24:20]),

    .rd_e(rd_e),

    .result_src_e(result_src_e),

    .stall_f(stall_f),
    .stall_d(stall_d),
    .flush_e(flush_e),
    .pc_src_e(pc_src_e)

);
ex_stage u_ex_stage(

    .rd1(rd1_e),
    .rd2(rd2_e),
    .imm_ext(imm_ext_e),

    .alu_src(alu_src_e),
    .alu_ctrl(alu_ctrl_e),

    .forward_a(forward_a),
    .forward_b(forward_b),

    .result_w(result_w),
    .alu_result_m(alu_result_m),

    .alu_result(alu_result_e),
    .write_data(write_data_e),
    .zero(zero_e)

);
ex_mem_reg u_ex_mem_reg(

    .clk(clk),
    .rst(rst),

    .reg_write_e(reg_write_e),
    .mem_write_e(mem_write_e),

    .result_src_e(result_src_e),

    .alu_result_e(alu_result_e),
    .write_data_e(write_data_e),

    .rd_e(rd_e),

    .reg_write_m(reg_write_m),
    .mem_write_m(mem_write_m),

    .result_src_m(result_src_m),

    .alu_result_m(alu_result_m),
    .write_data_m(write_data_m),

    .rd_m(rd_m)

);
data_mem u_data_mem(

    .clk(clk),

    .we(mem_write_m),

    .addr(alu_result_m),

    .write_data(write_data_m),

    .read_data(read_data_m)

);
mem_wb_reg u_mem_wb_reg(

    .clk(clk),
    .rst(rst),

    .reg_write_m(reg_write_m),

    .result_src_m(result_src_m),

    .alu_result_m(alu_result_m),
    .read_data_m(read_data_m),

    .rd_m(rd_m),

    .reg_write_w(reg_write_w),

    .result_src_w(result_src_w),

    .alu_result_w(alu_result_w),
    .read_data_w(read_data_w),

    .rd_w(rd_w)

);
result_mux u_result_mux(

    .result_src(result_src_w),

    .alu_result(alu_result_w),

    .mem_data(read_data_w),

    .pc_plus4(32'b0),

    .result(result_w)
);
always @(posedge clk) begin

    $display(
        "PC=%d INSTR=%h RESULT=%d RD=%d",
        pc_f,
        instr_f,
        result_w,
        rd_w
    );

end
endmodule