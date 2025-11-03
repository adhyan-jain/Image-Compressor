`timescale 1ns / 1ps

// 2-to-1 Multiplexer
// Selects between two 8-bit inputs based on select signal
module mux_2to1 (
    input [7:0] in0,
    input [7:0] in1,
    input sel,
    output [7:0] out
);

assign out = sel ? in1 : in0;

endmodule
