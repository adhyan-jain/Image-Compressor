`timescale 1ns / 1ps

// Barrel shifter for mux-based compression
// Implemented using cascaded 2:1 multiplexers (stages for 1, 2, and 4-bit shifts)

module barrel_mux_shifter (
    input  [7:0] data_in,
    input  [2:0] shift_amt,
    output [7:0] data_out
);

    // Stage 0: optional shift by 1
    wire [7:0] stage0_shift1 = {1'b0, data_in[7:1]};
    wire [7:0] stage0_out;
    mux_2to1 m1 (
        .in0(data_in),
        .in1(stage0_shift1),
        .sel(shift_amt[0]),
        .out(stage0_out)
    );

    // Stage 1: optional shift by 2 (applied to output of stage 0)
    wire [7:0] stage1_shift2 = {2'b00, stage0_out[7:2]};
    wire [7:0] stage1_out;
    mux_2to1 m2 (
        .in0(stage0_out),
        .in1(stage1_shift2),
        .sel(shift_amt[1]),
        .out(stage1_out)
    );

    // Stage 2: optional shift by 4 (applied to output of stage 1)
    wire [7:0] stage2_shift4 = {4'b0000, stage1_out[7:4]};
    mux_2to1 m3 (
        .in0(stage1_out),
        .in1(stage2_shift4),
        .sel(shift_amt[2]),
        .out(data_out)
    );

endmodule
