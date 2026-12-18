`timescale 1ns/1ps

module result_mux_tb;

reg [31:0] alu_result;
reg [31:0] mem_data;
reg [31:0] pc_plus4;

reg [1:0] result_src;

wire [31:0] result;

result_mux dut(

    .alu_result(alu_result),
    .mem_data(mem_data),
    .pc_plus4(pc_plus4),

    .result_src(result_src),

    .result(result)

);

initial begin

    $dumpfile("sim/result_mux.vcd");
    $dumpvars(0,result_mux_tb);

    alu_result = 32'd111;
    mem_data   = 32'd222;
    pc_plus4   = 32'd333;

    result_src = 2'b00;
    #10;

    result_src = 2'b01;
    #10;

    result_src = 2'b10;
    #10;

    $finish;

end

initial begin

$monitor(
"T=%0t SRC=%b RESULT=%d",
$time,
result_src,
result
);

end

endmodule