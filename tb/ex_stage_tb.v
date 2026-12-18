`timescale 1ns/1ps

module ex_stage_tb;

reg [31:0] rd1;
reg [31:0] rd2;
reg [31:0] imm_ext;

reg alu_src;
reg [3:0] alu_ctrl;

wire [31:0] alu_result;
wire [31:0] write_data;

ex_stage dut(

    .rd1(rd1),
    .rd2(rd2),
    .imm_ext(imm_ext),

    .alu_src(alu_src),
    .alu_ctrl(alu_ctrl),

    .alu_result(alu_result),
    .write_data(write_data)

);

initial begin

    $dumpfile("sim/ex_stage.vcd");
    $dumpvars(0, ex_stage_tb);

    rd1 = 20;
    rd2 = 10;
    imm_ext = 5;

    alu_src = 0;
    alu_ctrl = 4'b0000;
    #10;

    alu_src = 1;
    alu_ctrl = 4'b0000;
    #10;

    $finish;

end

initial begin

    $monitor(
    "T=%0t ALUSRC=%b RESULT=%d WD=%d",
    $time,
    alu_src,
    alu_result,
    write_data
    );

end

endmodule