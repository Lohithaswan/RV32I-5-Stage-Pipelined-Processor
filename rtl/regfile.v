module regfile(
    input wire clk,
    input wire we,

    input wire [4:0] rs1_addr,
    input wire [4:0] rs2_addr,
    input wire [4:0] rd_addr,

    input wire [31:0] write_data,

    output wire [31:0] read_data1,
    output wire [31:0] read_data2
);
reg [31:0] regs [0:31];
always @(posedge clk) begin
    if (we && (rd_addr != 5'd0))
        regs[rd_addr] <= write_data;
end
assign read_data1 =(rs1_addr == 5'd0) ? 32'd0 :  regs[rs1_addr];
assign read_data2 =(rs2_addr == 5'd0) ? 32'd0 :  regs[rs2_addr];
endmodule
