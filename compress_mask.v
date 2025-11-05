`timescale 1ns / 1ps

// Image Compression - Mask Method
module compress_mask;
    integer out_file, i, pixel_count;
    integer start_time, end_time;
    reg [7:0] pixel_data [0:100000];
    reg [7:0] compressed_value;

    initial begin
        start_time = $time;
        $display("MASK Method: Starting compression...");
        
    // Read input pixels from a file placed next to this simulation (use relative path)
    $readmemh("input_pixels.txt", pixel_data);
        
        pixel_count = 0;
        while (pixel_data[pixel_count] !== 8'hxx && pixel_count < 100000) begin
            pixel_count = pixel_count + 1;
        end
        
    // Write output next to this simulation (use relative path)
    out_file = $fopen("compressed_mask.txt", "w");
       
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
        $display("MASK Method: Compressed %0d -> %0d values | Time: %0d ns", pixel_count, pixel_count/2, end_time - start_time);
        $finish;
    end
endmodule
