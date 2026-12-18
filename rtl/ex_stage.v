module ex_stage(

    input wire [31:0] rd1,
    input wire [31:0] rd2,
    input wire [31:0] imm_ext,

    input wire alu_src,
    input wire [3:0] alu_ctrl,

    input wire [1:0] forward_a,
    input wire [1:0] forward_b,

    input wire [31:0] result_w,
    input wire [31:0] alu_result_m,

    output wire [31:0] alu_result,
    output wire [31:0] write_data,
    output wire zero
);
wire [31:0] src_b;
reg [31:0] src_a;
reg [31:0] src_b_reg;
always @(*) begin

    case(forward_a)

        2'b00:
            src_a = rd1;

        2'b01:
            src_a = result_w;

        2'b10:
            src_a = alu_result_m;

        default:
            src_a = rd1;

    endcase

end
always @(*) begin

    case(forward_b)

        2'b00:
            src_b_reg = rd2;

        2'b01:
            src_b_reg = result_w;

        2'b10:
            src_b_reg = alu_result_m;

        default:
            src_b_reg = rd2;

    endcase

end
assign src_b = alu_src ? imm_ext : src_b_reg;
alu u_alu(
    .a(src_a),
    .b(src_b),
    .alu_ctrl(alu_ctrl),
    .result(alu_result),
    .zero(zero)
);
assign write_data = src_b_reg;
endmodule