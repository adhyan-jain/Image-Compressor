# Simple Compression Script for ModelSim
# Runs both mask and mux compression methods

echo "=== IMAGE COMPRESSION ==="
echo ""

# Clean up
catch {quit -sim}
catch {vdel -all}
vlib work

# Compile and run MASK compression
echo "Running MASK compression..."
# Mask uses pure shift operator, no mux dependency
vlog barrel_shifter_mask.v
vlog compress_mask.v
vsim work.compress_mask
run -all
quit -sim
echo ""

# Compile and run MUX compression
echo "Running MUX compression..."
# Compile dependencies first (explicit hierarchy)
vlog mux_2to1.v
vlog barrel_mux_shifter.v
vlog compress_mux.v
vsim work.compress_mux
run -all
quit -sim
echo ""

echo "✓ Both compressions complete!"
echo "Next: python reconstruction.py"
