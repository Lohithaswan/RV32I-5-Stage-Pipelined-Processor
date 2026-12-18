`timescale 1ns/1ps

module pc_mux_tb;

reg [31:0] pc_plus4;
reg [31:0] branch_target;
reg pc_src;

wire [31:0] pc_next;

pc_mux dut(
    .pc_plus4(pc_plus4),
    .branch_target(branch_target),
    .pc_src(pc_src),
    .pc_next(pc_next)
);

initial begin

    $dumpfile("sim/pc_mux.vcd");
    $dumpvars(0, pc_mux_tb);

    pc_plus4      = 4;
    branch_target = 100;

    pc_src = 0;
    #10;

    pc_src = 1;
    #10;

    $finish;

end

initial begin
    $monitor(
        "Time=%0t pc_src=%b pc_next=%0d",
        $time,
        pc_src,
        pc_next
    );
end

endmodule