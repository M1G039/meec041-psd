# Clocked synchronous sequential circuits

Using a single global clock signal.

## Register-Transfer Level (RTL)

- Registers hold data;
- Registers are interconnected by combinational functions. When data travels between registers, we can perform operations on it;
- Registers are edge-triggered with the same clocl-edge. This mean the data is only updated on a common signal edge;
- When writting ans HDL module, we need to define what happens every clock cycle. This means all **data transfers between registers** and if any operations are performed on them.

Example of a basic sequential process:
```verilog
always @(posedge main_clock)
begin
    rout <= <expression>;
end
```

There are two types of assignment expressions:
- Blocking assignments:
```z = <expression>;```
- Non-blocking assignments:
```z <= <expression>;```

**Blocking assignments** happen **ONLY** in combinational circuits. This means they execute sequentially in an `always` block and as a result, create a combinational block if used inside an `always @(*)` block.
```verilog
// Statements execute in the order they are written.
always @(*) begin
    a = b; 
    c = a; // uses the new value of a
end
```

**Non-blocking assignments** execute concurrently. This means that all assignments happen in simultaneous and are scheduled to complete at the end of the current clock cycle. This is used in sequential logic (flip-flops/registers) in clocked `always` blocks.

As a best practice rule:
- Use `<=` (non-blocking) for sequential logic in clocked `always` blocks;
- Use `=` (blocking) for combinational logic in `always @(*)` blocks;
- Never mix both types in the same `always` block.

### Synchronous ans asynchronous reset.
In a synchronous reset, the reset action only happens on the active clock edge. This means the reset signal is nothing more that a "normal" input.

In an asynchronous reset, the reset action happens immediatly after the reset pin is asserted. This also means that when the reset signal is active, the clock edge is ignored.

```verilog
always @(posedge CLK or posedge RST)
begin
    if ( RST )      // This needs to be the first condition evaluated!
        Q <= 1'b0;
    else
        Q <= D;
end
```

## Memory
There are various ways to describe memory in Verilog.

### ROM (Read-Only Memory)
ROM has fixed data "stored" at design time. Below is an example of a ROM module.
```verilog
module rom_memory (
    input  [3:0] address,     // 4-bit address input
    output reg [31:0] dataout // 32-bit data output
);

always @*
  case (address)
    4'd0: dataout = 32'h1234_5678;
    4'd1: dataout = 32'hABCD_EF00;
    // ... up to 4'd15 (4 bits of address -> 16 locations)

    default: dataout = 32'h0000_0000;
  endcase

endmodule
```

External files can also be used to load data fixed data at design time.
```verilog
module rom_memory (
    input  [1:0] address,     // 2-bit for 4 locations
    output [31:0] dataout
);

reg [31:0] myROM[0:3];               // Declares a memory array myROM of 4 locations
initial                              // Runs once at the simulation start
  $readmemh("datafile.hex", myROM);  // Reads from a .hex file
assign dataout = myROM[address];     // Assigns to the output the value in ROM for the
                                     // corresponding address input.

endmodule
```