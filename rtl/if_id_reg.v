module if_id_reg(
    input wire clk,
    input wire rst,
    input wire stall_d,
    input wire flush_d,
    input wire [31:0] pc_f,
    input wire [31:0] instr_f,
    output reg [31:0] pc_d,
    output reg [31:0] instr_d
);
always @(posedge clk) begin

    if (rst || flush_d) begin
        pc_d    <= 32'b0;
        instr_d <= 32'h00000013;   // NOP = addi x0,x0,0
    end

    else if (!stall_d) begin
        pc_d    <= pc_f;
        instr_d <= instr_f;
    end

end
endmodule