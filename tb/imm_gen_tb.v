`timescale 1ns/1ps

module imm_gen_tb;

reg  [31:0] instr;
wire [31:0] imm_ext;

imm_gen dut(
    .instr(instr),
    .imm_ext(imm_ext)
);

initial begin

    $dumpfile("sim/imm_gen.vcd");
    $dumpvars(0, imm_gen_tb);

    // ADDI x1,x0,5

    instr = 32'h00500093;
    #10;

    // SW example

    instr = 32'h00112423;
    #10;

    // BEQ example

    instr = 32'h00208463;
    #10;

    // JAL example

    instr = 32'h008000EF;
    #10;

    $finish;

end

initial begin
    $monitor(
    "Time=%0t Instr=%h Imm=%0d",
    $time,
    instr,
    imm_ext
    );
end

endmodule