module mem_wb_reg(
    input wire clk,
    input wire rst,

    input wire reg_write_m,

    input wire [1:0] result_src_m,

    input wire [31:0] alu_result_m,
    input wire [31:0] read_data_m,

    input wire [4:0] rd_m,

    output reg reg_write_w,

    output reg [1:0] result_src_w,

    output reg [31:0] alu_result_w,
    output reg [31:0] read_data_w,

    output reg [4:0] rd_w
);

always @(posedge clk) begin

    if(rst) begin

        reg_write_w  <= 0;

        result_src_w <= 0;

        alu_result_w <= 0;
        read_data_w  <= 0;

        rd_w         <= 0;
    end
    else begin

        reg_write_w  <= reg_write_m;

        result_src_w <= result_src_m;

        alu_result_w <= alu_result_m;
        read_data_w  <= read_data_m;

        rd_w         <= rd_m;
    end
end
endmodule