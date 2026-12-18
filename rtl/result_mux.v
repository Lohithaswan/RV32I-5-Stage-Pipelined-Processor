module result_mux(

    input wire [31:0] alu_result,
    input wire [31:0] mem_data,
    input wire [31:0] pc_plus4,

    input wire [1:0] result_src,

    output reg [31:0] result
);
always @(*) begin

    case(result_src)

        2'b00:
            result = alu_result;

        2'b01:
            result = mem_data;

        2'b10:
            result = pc_plus4;

        default:
            result = 32'd0;

    endcase

end

endmodule