module alu_decoder(
    input wire [1:0] alu_op,
    input wire [2:0] funct3,
    input wire [6:0] funct7,
    output reg [3:0] alu_ctrl
);
always @(*) begin
    case(alu_op)
        // Load/Store
        2'b00:
            alu_ctrl = 4'b0000; // ADD
        // Branch
        2'b01:
            alu_ctrl = 4'b0001; // SUB
        // R-Type / I-Type
        2'b10:
        begin
            case(funct3)
                3'b000:
                begin
                    if(funct7 == 7'b0100000)
                        alu_ctrl = 4'b0001; // SUB
                    else
                        alu_ctrl = 4'b0000; // ADD
                end
                3'b111:
                    alu_ctrl = 4'b0010; // AND

                3'b110:
                    alu_ctrl = 4'b0011; // OR

                3'b100:
                    alu_ctrl = 4'b0100; // XOR

                3'b001:
                    alu_ctrl = 4'b0101; // SLL

                3'b101:
                    alu_ctrl = 4'b0110; // SRL

                3'b010:
                    alu_ctrl = 4'b0111; // SLT

                default:
                    alu_ctrl = 4'b0000;
            endcase
        end
        default:
            alu_ctrl = 4'b0000;
    endcase
end
endmodule