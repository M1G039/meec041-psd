// M.EEC041 - Digital Systems Design
// Sequential Non-Restoring Division Algorithm
// 32-bit unsigned integer divider
module psddivide(
    input clock,              // master clock, posedge
    input reset,              // synch reset, active high
    input start,              // start a new division
    input stop,               // load output registers
    input [31:0] dividend,    // dividend
    input [31:0] divisor,     // divisor
    output reg [31:0] quotient, // quotient (register)
    output reg [31:0] rest    // rest (register)
);

    // Internal registers
    reg [31:0] rdivisor;      // Divisor register
    reg [63:0] rdiv;          // 64-bit register for dividend and partial results

    // Combinational signals
    wire [32:0] prest;        // Partial rest (33 bits to include sign)

    // =========================================================================
    // Combinational block: Compute partial rest (prest)
    // This corresponds to the subtraction block in Figure 1
    // =========================================================================
    assign prest = rdiv[63:31] - {1'b0, rdivisor};

    // =========================================================================
    // Sequential block: rdivisor register
    // Loads divisor @ rising edge of the start signal (clock enable)
    // Reset signal sets the register value to all zeroes
    // =========================================================================
    always @(posedge clock) begin
        if (reset)
            rdivisor <= 32'b0;
        else if (start)
            rdivisor <= divisor;
    end

    // =========================================================================
    // Sequential block: rdiv register (64-bit)
    // Loads dividend in lower 32 bits when start is asserted
    // Otherwise updates based on the non-restoring division algorithm
    // =========================================================================
    always @(posedge clock) begin
        if (reset)
            rdiv <= 64'b0;
        else if (start)
            rdiv <= {32'b0, dividend};  // Load dividend in lower 32 bits
        else begin
            // Shift and update quotient bit
            rdiv[30:0] <= {rdiv[29:0], ~prest[32]};
            // Update partial remainder based on sign
            if (prest[32])
                rdiv[63:31] <= rdiv[62:30];
            else
                rdiv[63:31] <= {prest[31:0], rdiv[30]};
        end
    end

    // =========================================================================
    // Sequential block: Output registers (quotient and rest)
    // Load final results when stop is asserted
    // Uses stop as clock enable signal
    // =========================================================================
    always @(posedge clock) begin
        if (reset) begin
            quotient <= 32'b0;
            rest <= 32'b0;
        end
        else if (stop) begin
            quotient <= rdiv[31:0];   // Quotient is in lower 32 bits
            rest <= rdiv[63:32];      // Rest is in upper 32 bits
        end
    end

endmodule
