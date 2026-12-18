`timescale 1ns/1ps

module data_mem_tb;

reg clk;
reg we;

reg [31:0] addr;
reg [31:0] write_data;

wire [31:0] read_data;

data_mem dut(

    .clk(clk),
    .we(we),

    .addr(addr),
    .write_data(write_data),

    .read_data(read_data)

);

always #5 clk = ~clk;

initial begin

    $dumpfile("sim/data_mem.vcd");
    $dumpvars(0,data_mem_tb);

    clk = 0;

    we = 1;

    addr = 32'd0;
    write_data = 32'd123;
    #10;

    addr = 32'd4;
    write_data = 32'd456;
    #10;

    we = 0;

    addr = 32'd0;
    #10;

    addr = 32'd4;
    #10;

    $finish;

end

initial begin

$monitor(
"T=%0t WE=%b ADDR=%d WD=%d RD=%d",
$time,
we,
addr,
write_data,
read_data
);

end

endmodule