# Image Compression Script

echo "=== IMAGE COMPRESSION ==="
echo ""

catch {quit -sim}
catch {vdel -all}
vlib work

echo "Running MASK compression..."
vlog barrel_shifter_mask.v
vlog compress_mask.v
vsim work.compress_mask
run -all
quit -sim
echo ""

echo "Running MUX compression..."
vlog mux_2to1.v
vlog barrel_mux_shifter.v
vlog compress_mux.v
vsim work.compress_mux
run -all
quit -sim
echo ""

echo "✓ Compression complete!"
exit
