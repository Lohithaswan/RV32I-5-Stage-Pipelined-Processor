module pc_reg(
    input  wire        clk,
    input  wire        rst,
    input  wire [31:0] pc_next,
    input wire stall_f,
    output reg  [31:0] pc
);

always @(posedge clk) begin

    if(rst)

        pc <= 0;

    else if(!stall_f)

        pc <= pc_next;

end

endmodule