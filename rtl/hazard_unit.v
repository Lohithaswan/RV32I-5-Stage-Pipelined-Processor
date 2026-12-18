module hazard_unit(

    input wire [4:0] rs1_d,
    input wire [4:0] rs2_d,

    input wire [4:0] rd_e,

    input wire [1:0] result_src_e,
    input wire pc_src_e,

    output wire stall_f,
    output wire stall_d,
    output wire flush_e

);

wire lw_stall;

assign lw_stall =
       (result_src_e == 2'b01) &&
       ((rs1_d == rd_e) || (rs2_d == rd_e)) &&
       (rd_e != 0);

assign stall_f = lw_stall;
assign stall_d = lw_stall;
assign flush_e = lw_stall | pc_src_e;

endmodule
