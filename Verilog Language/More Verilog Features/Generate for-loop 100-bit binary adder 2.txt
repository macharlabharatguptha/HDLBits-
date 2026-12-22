module top_module( 
    input [99:0] a, b,
    input cin,
    output [99:0] cout,
    output [99:0] sum
);
    genvar i;
    generate
        for (i = 0; i < 100; i = i + 1) begin : adder_chain
            if (i == 0) begin
                fadd fa0 ( .a(a[0]), .b(b[0]), .cin(cin),       .cout(cout[0]), .sum(sum[0]) );
            end else begin
                fadd fai ( .a(a[i]), .b(b[i]), .cin(cout[i-1]), .cout(cout[i]), .sum(sum[i]) );
            end
        end
    endgenerate
endmodule

module fadd(
    input a, b, cin,
    output cout, sum
);
    assign {cout, sum} = a + b + cin;
endmodule
