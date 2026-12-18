`timescale 1ns/1ps

module hazard_unit_tb;

reg [4:0] rs1_d;
reg [4:0] rs2_d;

reg [4:0] rd_e;

reg [1:0] result_src_e;

wire stall_f;
wire stall_d;
wire flush_e;

hazard_unit dut(

    .rs1_d(rs1_d),
    .rs2_d(rs2_d),

    .rd_e(rd_e),

    .result_src_e(result_src_e),

    .stall_f(stall_f),
    .stall_d(stall_d),
    .flush_e(flush_e)

);

initial begin

    rs1_d = 5'd1;
    rs2_d = 5'd3;

    rd_e = 5'd1;

    result_src_e = 2'b01;

    #10;

    rs1_d = 5'd4;
    rs2_d = 5'd5;

    #10;

    $finish;

end

initial begin

    $monitor(
        "SF=%b SD=%b FE=%b",
        stall_f,
        stall_d,
        flush_e
    );

end

endmodule