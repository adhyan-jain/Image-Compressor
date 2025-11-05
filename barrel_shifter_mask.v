`timescale 1ns / 1ps

// Barrel shifter using shift operator
module barrel_shifter_mask (
    input  [7:0] data_in,
    input  [2:0] shift_amt,
    output [7:0] data_out
);

    assign data_out = data_in >> shift_amt;

endmodule
