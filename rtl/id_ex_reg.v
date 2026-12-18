module id_ex_reg(
    input wire clk,
    input wire rst,
    // control
    input wire reg_write_d,
    input wire mem_write_d,
    input wire alu_src_d,
    input wire branch_d,
    input wire jump_d,

    input wire [1:0] result_src_d,
    input wire [3:0] alu_ctrl_d,

    // data
    input wire [31:0] rd1_d,
    input wire [31:0] rd2_d,
    input wire [31:0] imm_ext_d,
    // register ids
    input wire [4:0] rs1_d,
    input wire [4:0] rs2_d,
    input wire [4:0] rd_d,

    input wire flush_e,
    input wire [31:0] pc_d,
    // outputs
    output reg reg_write_e,
    output reg mem_write_e,
    output reg alu_src_e,
    output reg branch_e,
    output reg jump_e,
    output reg [1:0] result_src_e,
    output reg [3:0] alu_ctrl_e,
    output reg [31:0] rd1_e,
    output reg [31:0] rd2_e,
    output reg [31:0] imm_ext_e,
    output reg [4:0] rs1_e,
    output reg [4:0] rs2_e,
    output reg [4:0] rd_e,
    output reg [31:0] pc_e

);
always @(posedge clk) begin
    if(rst || flush_e)
begin
    pc_e <= 32'b0;

    reg_write_e <= 0;
    mem_write_e <= 0;

    alu_src_e <= 0;
    branch_e <= 0;
    jump_e <= 0;

    result_src_e <= 0;
    alu_ctrl_e <= 0;

    rd1_e <= 0;
    rd2_e <= 0;
    imm_ext_e <= 0;

    rs1_e <= 0;
    rs2_e <= 0;
    rd_e  <= 0;

end
    else begin
        pc_e <= pc_d;
        reg_write_e  <= reg_write_d;
        mem_write_e  <= mem_write_d;
        alu_src_e    <= alu_src_d;
        branch_e     <= branch_d;
        jump_e       <= jump_d;
        result_src_e <= result_src_d;
        alu_ctrl_e   <= alu_ctrl_d;
        rd1_e        <= rd1_d;
        rd2_e        <= rd2_d;
        imm_ext_e    <= imm_ext_d;
        rs1_e        <= rs1_d;
        rs2_e        <= rs2_d;
        rd_e         <= rd_d;
    end
end
endmodule