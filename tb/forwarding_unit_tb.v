`timescale 1ns/1ps

module forwarding_unit_tb;

reg [4:0] rs1_e;
reg [4:0] rs2_e;

reg [4:0] rd_m;
reg [4:0] rd_w;

reg reg_write_m;
reg reg_write_w;

wire [1:0] forward_a;
wire [1:0] forward_b;

forwarding_unit dut(

    .rs1_e(rs1_e),
    .rs2_e(rs2_e),

    .rd_m(rd_m),
    .rd_w(rd_w),

    .reg_write_m(reg_write_m),
    .reg_write_w(reg_write_w),

    .forward_a(forward_a),
    .forward_b(forward_b)

);

initial begin

    rs1_e = 5'd1;
    rs2_e = 5'd2;

    rd_m = 5'd1;
    rd_w = 5'd0;

    reg_write_m = 1;
    reg_write_w = 0;

    #10;

    rd_m = 5'd0;
    rd_w = 5'd2;

    reg_write_m = 0;
    reg_write_w = 1;

    #10;

    $finish;

end

initial begin

    $monitor(
        "FA=%b FB=%b",
        forward_a,
        forward_b
    );

end

endmodule