module if_stage(

    input wire clk,
    input wire rst,
    input wire stall_f,

    input wire pc_src,
    input wire [31:0] branch_target,

    output wire [31:0] pc,
    output wire [31:0] instr
);

wire [31:0] pc_next;
wire [31:0] pc_plus4;

pc_reg u_pc_reg(
    .clk(clk),
    .rst(rst),
    .pc_next(pc_next),
    .stall_f(stall_f),
    .pc(pc)
);

pc_adder u_pc_adder(
    .pc(pc),
    .pc_plus4(pc_plus4)
);

pc_mux u_pc_mux(
    .pc_plus4(pc_plus4),
    .branch_target(branch_target),
    .pc_src(pc_src),
    .pc_next(pc_next)
);

instr_mem u_instr_mem(
    .addr(pc),
    .instr(instr)
);

endmodule