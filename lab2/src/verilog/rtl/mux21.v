`timescale 1ns/1ns

module mux21(
        input [7:0] a,
        input [7:0] b,
        input [1:0] sel,
        output reg y
        );
        always @*
        begin
        if ( sel )
        y = a;
        else
        y = b;
        End
endmodule
