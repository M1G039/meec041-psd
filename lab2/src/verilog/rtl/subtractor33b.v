`timescale 1ns/1ns
/*
Structural model of a 33-bit subtractor
*/

module subtractor33b ( input  [32:0] a,
                       input  [32:0] b,
                       input         clock,
                       output [32:0] out,
                       output        lastbit
                       );


always @(posedge clock)
begin
    out <= a-b;
    lastbit <=
end

endmodule
