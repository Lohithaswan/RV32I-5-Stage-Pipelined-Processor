module ex_mem_reg(
    input wire clk,
    input wire rst,

    input wire reg_write_e,
    input wire mem_write_e,

    input wire [1:0] result_src_e,

    input wire [31:0] alu_result_e,
    input wire [31:0] write_data_e,

    input wire [4:0] rd_e,

    output reg reg_write_m,
    output reg mem_write_m,

    output reg [1:0] result_src_m,

    output reg [31:0] alu_result_m,
    output reg [31:0] write_data_m,

    output reg [4:0] rd_m
);
always @(posedge clk) begin
    if(rst) begin
        reg_write_m <= 0;
        mem_write_m <= 0;
        result_src_m <= 0;
        alu_result_m <= 0;
        write_data_m <= 0;
        rd_m <= 0;
    end
    else begin
        reg_write_m <= reg_write_e;
        mem_write_m <= mem_write_e;
        result_src_m <= result_src_e;
        alu_result_m <= alu_result_e;
        write_data_m <= write_data_e;
        rd_m <= rd_e;
    end
end
endmodule