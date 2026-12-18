module main_decoder(
    input wire [6:0] opcode,

    output reg  reg_write,
    output reg  alu_src,
    output reg  mem_write,
    output reg  branch,
    output reg  jump,
    output reg [1:0] result_src,
    output reg [1:0] alu_op
);
always @(*) begin
    reg_write = 0;
    alu_src   = 0;
    mem_write = 0;
    branch    = 0;
    jump      = 0;
    result_src= 2'b00;
    alu_op    = 2'b00;

    case(opcode)
        //R-Type
        7'b0110011:
        begin
            reg_write = 1;
            alu_src   = 0;
            alu_op    = 2'b10;
        end
        // I-Type ADDI
        7'b0010011:
        begin
            reg_write = 1;
            alu_src   = 1;
            alu_op    = 2'b10;
        end
        // LW
        7'b0000011:
        begin
            reg_write = 1;
            alu_src   = 1;
            result_src= 2'b01;
            alu_op    = 2'b00;
        end
        // SW
        7'b0100011:
        begin
            mem_write = 1;
            alu_src   = 1;
            alu_op    = 2'b00;
        end
        // BEQ
        7'b1100011:
        begin
            branch = 1;
            alu_op = 2'b01;
        end
        // JAL
        7'b1101111:
        begin
            reg_write = 1;
            jump      = 1;
            result_src= 2'b10;
        end
    endcase
end
endmodule