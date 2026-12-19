`timescale 1ns / 1ps

module tb_counter;

    reg               clk = 0;
    reg               rst = 1;
    reg  signed [7:0] a   = 8'sd0;
    reg  signed [7:0] b   = 8'sd0;
    wire signed [8:0] sum;
    wire signed [8:0] diff;

    counter uut (
        .clk(clk),
        .rst(rst),
        .a(a),
        .b(b),
        .sum(sum),
        .diff(diff)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_counter);

        #12 rst = 0;

        @(posedge clk);
        a <= 8'sd50;
        b <= 8'sd30;

        @(posedge clk);
        a <= 8'sd20;
        b <= -8'sd45;

        @(posedge clk);
        a <= 8'sd100;
        b <= 8'sd100;

        #30;
        $finish;
    end

endmodule
