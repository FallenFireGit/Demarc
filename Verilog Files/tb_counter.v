`timescale 1ns / 1ps

module tb_counter;
    reg clk = 0;
    reg rst = 1;
    wire [3:0] count;

    counter uut (
        .clk(clk),
        .rst(rst),
        .count(count)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_counter);

        #12 rst = 0;
        #100;
        $finish;
    end
endmodule
