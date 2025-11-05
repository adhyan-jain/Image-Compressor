`timescale 1ns / 1ps

// Image Compression - Mux Method
module compress_mux;
    integer out_file, i, pixel_count;
    integer start_time, end_time;
    reg [7:0] pixel_data [0:100000];
    reg [7:0] compressed_value;
    reg [7:0] sum8;
    wire [7:0] half_sum;

    barrel_mux_shifter m1 (
        .data_in(sum8),
        .shift_amt(3'b001),
        .data_out(half_sum)
    );

    initial begin
        start_time = $time;
        $display("MUX Method: Starting compression...");
        
        $readmemh("C:/Users/Adhyan/OneDrive/Desktop/image_compressor/input_pixels.txt", pixel_data);
        
        pixel_count = 0;
        while (pixel_data[pixel_count] !== 8'hxx && pixel_count < 100000) begin
            pixel_count = pixel_count + 1;
        end
        
        out_file = $fopen("C:/Users/Adhyan/OneDrive/Desktop/image_compressor/compressed_mux.txt", "w");

        // Simple 2:1 average
        for (i = 0; i < pixel_count; i = i + 2) begin
            if (i + 1 < pixel_count) begin
                compressed_value = (pixel_data[i] + pixel_data[i+1]) >> 1;
            end else begin
                compressed_value = pixel_data[i];
            end
            $fwrite(out_file, "%02X\n", compressed_value);
        end
        
        $fclose(out_file);
        end_time = $time;
        $display("MUX Method: Compressed %0d -> %0d values | Time: %0d ns", pixel_count, pixel_count/2, end_time - start_time);
        $finish;
    end
endmodule
