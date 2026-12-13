# ==============================================================================
# Build both Lab 3 Block Designs (Part d & Part e)
# Run in Vivado Tcl Console: source D:/vivado_program/lab3/create_all.tcl
# ==============================================================================
source "D:/vivado_program/lab3/create_part_d.tcl"
source "D:/vivado_program/lab3/create_part_e.tcl"

# Default active top to Part d (first problem of Lab 3)
source "D:/vivado_program/lab3/use_part_d.tcl"

puts "=================================================================="
puts "ALL DONE! Lab 3 Part d and Part e Block Designs are created!"
puts "Current Top Module: part_d_wrapper (Part d: 2-Digit BCD Adder)"
puts "To switch Top Module quickly without rebuilding:"
puts "  Part d: source D:/vivado_program/lab3/use_part_d.tcl"
puts "  Part e: source D:/vivado_program/lab3/use_part_e.tcl"
puts "To build both bitstreams automatically:"
puts "  source D:/vivado_program/lab3/build_all_bits.tcl"
puts "=================================================================="
