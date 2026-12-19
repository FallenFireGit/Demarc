module counter (
    input  wire              clk,
    input  wire              rst,
    input  wire signed [7:0] a,
    input  wire signed [7:0] b,
    output reg  signed [8:0] sum,
    output reg  signed [8:0] diff
);

    always @(posedge clk) begin
        if (rst) begin
            sum  <= 9'sd0;
            diff <= 9'sd0;
        end else begin
            sum  <= a + b;
            diff <= a - b;
        end
    end

endmodule
