`timescale 1ns/1ps

module instr_mem_tb;

reg [31:0] addr;
wire [31:0] instr;

instr_mem dut(
    .addr(addr),
    .instr(instr)
);

initial begin

    $dumpfile("sim/instr_mem.vcd");
    $dumpvars(0, instr_mem_tb);

    addr = 0;
    #10;

    addr = 4;
    #10;

    addr = 8;
    #10;

    addr = 12;
    #10;

    $finish;
end

initial begin
    $monitor(
        "Time=%0t addr=%0d instr=%h",
        $time,
        addr,
        instr
    );
end

endmodule