`timescale 1ns / 1ps

// Simple Image Compression - Mux Method
// Compresses grayscale images by averaging every 2 pixels into 1 (2:1 ratio)

module compress_mux;
    integer out_file, i;
    integer pixel_count;
    reg [7:0] pixel_data [0:100000];
    reg [7:0] compressed_value;
    reg [7:0] sum8;                 // 8-bit sum (intentional truncation to match original behavior)
    wire [7:0] half_sum;            // (sum8 >> 1) produced by the barrel shifter built from muxes

    // Use the mux-built barrel shifter to divide by 2 (shift right by 1)
    barrel_mux_shifter m1 (
        .data_in(sum8),
        .shift_amt(3'b001),
        .data_out(half_sum)
    );

    initial begin
        $display("=== MUX COMPRESSION START ===");
        
        // Read grayscale pixel data
        $readmemh("C:/Users/Adhyan/OneDrive/Desktop/image_compressor/input_pixels.txt", pixel_data);
        
        // Count pixels
        pixel_count = 0;
        while (pixel_data[pixel_count] !== 8'hxx && pixel_count < 100000) begin
            pixel_count = pixel_count + 1;
        end
        $display("Found %0d pixels", pixel_count);
        
        // Open output file
        out_file = $fopen("C:/Users/Adhyan/OneDrive/Desktop/image_compressor/compressed_mux.txt", "w");
        
        // Compress: Average every 2 pixels into 1
        for (i = 0; i < pixel_count; i = i + 2) begin
            if (i + 1 < pixel_count) begin
                // Sum two 8-bit pixels (wrap to 8 bits like before), then shift by 1 using mux-based barrel shifter
                sum8 = pixel_data[i] + pixel_data[i+1];
                compressed_value = half_sum;
            end else begin
                compressed_value = pixel_data[i];
            end
            $fwrite(out_file, "%02X\n", compressed_value);
        end
        
        $fclose(out_file);
        $display("Compressed %0d pixels to %0d values (2:1 ratio)", pixel_count, pixel_count/2);
        $display("=== MUX COMPRESSION COMPLETE ===");
        $finish;
    end
endmodule
