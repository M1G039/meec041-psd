`timescale 1ns/1ns
/*
Structural model of a 64-bit register
*/

module register32b( input  [63:0] d,       // D input
                    input        clock,   // clock
			        input        reset,   // reset, synchronous with te clock
				    input        enable,
			        output [63:0] q       // Q output
			  );

always @(posedge clock)
begin
     if ( reset )
          q <= 64'h00;
          else
               if ( enable )
                    q <= d;
end

endmodule
