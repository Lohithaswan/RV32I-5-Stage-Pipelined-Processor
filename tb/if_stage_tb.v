`timescale 1ns/1ps

module if_stage_tb;

reg clk;
reg rst;

reg pc_src;
reg [31:0] branch_target;

wire [31:0] pc;
wire [31:0] instr;

if_stage dut(
    .clk(clk),
    .rst(rst),
    .pc_src(pc_src),
    .branch_target(branch_target),
    .pc(pc),
    .instr(instr)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("sim/if_stage.vcd");
    $dumpvars(0, if_stage_tb);

    clk = 0;
    rst = 1;

    pc_src = 0;
    branch_target = 32'd100;

    #10;
    rst = 0;

    #50;

    pc_src = 1;

    #10;

    pc_src = 0;

    #30;

    $finish;

end

initial begin
    $monitor(
        "Time=%0t PC=%0d INSTR=%h",
        $time,
        pc,
        instr
    );
end

endmodule