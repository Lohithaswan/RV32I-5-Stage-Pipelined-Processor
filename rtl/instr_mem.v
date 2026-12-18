module instr_mem #(
    parameter DEPTH = 256
)(
    input  wire [31:0] addr,
    output wire [31:0] instr
);

reg [31:0] mem [0:DEPTH-1];

initial begin
    $readmemh("program.mem", mem);
end

assign instr = mem[addr[31:2]];

endmodule
