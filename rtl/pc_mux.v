module pc_mux(

    input wire [31:0] pc_plus4,
    input wire [31:0] branch_target,

    input wire pc_src,

    output wire [31:0] pc_next

);

assign pc_next =(pc_src) ? branch_target : pc_plus4;

endmodule
