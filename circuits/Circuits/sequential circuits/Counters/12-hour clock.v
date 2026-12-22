module top_module(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);
    wire ss_roll = ena && (ss == 8'h59);
    wire mm_roll = ss_roll && (mm == 8'h59);

    always @(posedge clk) begin
        if (reset) begin
            ss <= 8'h00;
            mm <= 8'h00;
            hh <= 8'h12;
            pm <= 1'b0;
        end else begin
            // Seconds (00 to 59)
            if (ena) begin
                if (ss == 8'h59)
                    ss <= 8'h00;
                else if (ss[3:0] == 4'd9)
                    ss <= {ss[7:4] + 4'd1, 4'd0};
                else
                    ss <= ss + 8'd1;
            end

            // Minutes (00 to 59)
            if (ss_roll) begin
                if (mm == 8'h59)
                    mm <= 8'h00;
                else if (mm[3:0] == 4'd9)
                    mm <= {mm[7:4] + 4'd1, 4'd0};
                else
                    mm <= mm + 8'd1;
            end

            // Hours (12, 01..11) and AM/PM toggle at 11:59:59
            if (mm_roll) begin
                if (hh == 8'h11) begin
                    hh <= 8'h12;
                    pm <= ~pm;
                end else if (hh == 8'h12) begin
                    hh <= 8'h01;
                end else if (hh[3:0] == 4'd9) begin
                    hh <= {hh[7:4] + 4'd1, 4'd0};
                end else begin
                    hh <= hh + 8'd1;
                end
            end
        end
    end
endmodule
