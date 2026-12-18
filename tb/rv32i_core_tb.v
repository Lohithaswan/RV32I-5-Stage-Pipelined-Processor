`timescale 1ns/1ps

module rv32i_core_tb;

reg clk;
reg rst;

rv32i_core dut(
    .clk(clk),
    .rst(rst)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("sim/rv32i_core.vcd");
    $dumpvars(0,rv32i_core_tb);

    clk = 0;
    rst = 1;

    #20;
    rst = 0;

    #200;

    $finish;

end


always @(posedge clk) begin

    if(!rst) begin

        $display("----------------------------------------------------------");

        $display("PC        = %d", dut.pc_f);
        $display("INSTR     = %h", dut.instr_f);

        $display("RD1       = %d", dut.rd1_e);
        $display("RD2       = %d", dut.rd2_e);

        $display("IMM       = %d", dut.imm_ext_e);

        $display("ALU_RES   = %d", dut.alu_result_e);

        $display("WRITEBACK = %d", dut.result_w);

        $display("RD        = %d", dut.rd_w);

        $display("STALL_F   = %b", dut.stall_f);
        $display("STALL_D   = %b", dut.stall_d);
        $display("FLUSH_E   = %b", dut.flush_e);

        $display("FWD_A     = %b", dut.forward_a);
        $display("FWD_B     = %b", dut.forward_b);

        $display("PC_SRC    = %b", dut.pc_src_e);

    end

end

endmodule