module top_module (
    input [2:0] SW,
    input [1:0] KEY,
    output reg [2:0] LEDR
);
    wire clk = KEY[0];
    wire L   = KEY[1];

    always @(posedge clk) begin
        LEDR[0] <= L ? SW[0] : LEDR[2];
        LEDR[1] <= L ? SW[1] : LEDR[0];
        LEDR[2] <= L ? SW[2] : (LEDR[1] ^ LEDR[2]);
    end
endmodule
