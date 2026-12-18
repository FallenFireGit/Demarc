module counter ( //think of this as creating a custom IC footprint in KiCAD
    input wire clk, //creates a 1-bit input pin named clk
    input wire rst,
    output reg [3:0] count 
    /* Go from Most Significant Bit 2^3 -> Least Significant Bit 2^0
    I need to ensure I have enough bits otherwise numbers wrap around

    There is a difference betwee sample rate (speed) and FFT size (chunk size)

    For what I want to do MP4 audio runs at 44.1kHz or 48kHz samples per second
    These are basically "points" on a graph. You cant determine what a sound looks like with a single point

    So when I start designing I have to take into consideration how much memory I want to use for sample rate

    From my understanding a FFT works by making computation signficanty easier instead of doing FPC or trigonometry 


    */
);

    always @(posedge clk) begin
        if(rst)
            count <= 4'b0000;
        else
            count <= count +1;
    end

endmodule