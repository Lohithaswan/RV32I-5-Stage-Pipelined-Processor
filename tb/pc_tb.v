`timescale 1ns/1ps

module pc_tb;

reg clk;
reg rst;
reg [31:0] pc_next;
wire [31:0] pc;

pc dut(
    .clk(clk),
    .rst(rst),
    .pc_next(pc_next),
    .pc(pc)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("sim/pc.vcd");
    $dumpvars(0, pc_tb);

    clk = 0;
    rst = 1;
    pc_next = 0;

    #10;
    rst = 0;

    pc_next = 32'd4;
    #10;

    pc_next = 32'd8;
    #10;

    pc_next = 32'd12;
    #10;

    $finish;
end
initial begin
    $monitor(
        "Time=%0t rst=%b pc_next=%d pc=%d",
        $time,
        rst,
        pc_next,
        pc
    );
end

endmodule