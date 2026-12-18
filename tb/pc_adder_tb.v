`timescale 1ns/1ps

module pc_adder_tb;

reg [31:0] pc;
wire [31:0] pc_plus4;

pc_adder dut(
    .pc(pc),
    .pc_plus4(pc_plus4)
);

initial begin

    $dumpfile("sim/pc_adder.vcd");
    $dumpvars(0, pc_adder_tb);

    pc = 0;
    #10;

    pc = 4;
    #10;

    pc = 8;
    #10;

    pc = 100;
    #10;

    $finish;
end
initial begin
    $monitor(
        "Time=%0t pc=%0d pc_plus4=%0d",
        $time,
        pc,
        pc_plus4
    );
end

endmodule