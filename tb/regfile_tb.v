`timescale 1ns/1ps

module regfile_tb;

reg clk;
reg we;

reg [4:0] rs1_addr;
reg [4:0] rs2_addr;
reg [4:0] rd_addr;

reg [31:0] write_data;

wire [31:0] read_data1;
wire [31:0] read_data2;

regfile dut(

    .clk(clk),
    .we(we),

    .rs1_addr(rs1_addr),
    .rs2_addr(rs2_addr),

    .rd_addr(rd_addr),

    .write_data(write_data),

    .read_data1(read_data1),
    .read_data2(read_data2)

);

always #5 clk = ~clk;

initial begin

    $dumpfile("sim/regfile.vcd");
    $dumpvars(0, regfile_tb);

    clk = 0;
    we  = 0;

    rs1_addr = 0;
    rs2_addr = 0;

    rd_addr = 0;
    write_data = 0;

    // write x1 = 5

    #10;
    we = 1;
    rd_addr = 5'd1;
    write_data = 32'd5;

    #10;

    // write x2 = 10

    rd_addr = 5'd2;
    write_data = 32'd10;

    #10;

    we = 0;

    // read x1 and x2

    rs1_addr = 5'd1;
    rs2_addr = 5'd2;

    #10;

    // try writing x0

    we = 1;
    rd_addr = 5'd0;
    write_data = 32'd999;

    #10;

    we = 0;
    rs1_addr = 5'd0;

    #10;

    $finish;

end

initial begin
    $monitor(
    "T=%0t we=%b rs1=%d rs2=%d rd=%d wd=%d rd1=%d rd2=%d",
    $time,
    we,
    rs1_addr,
    rs2_addr,
    rd_addr,
    write_data,
    read_data1,
    read_data2
    );
end

endmodule