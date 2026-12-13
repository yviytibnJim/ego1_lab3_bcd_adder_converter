# Automatically build both bitstreams (part_d.bit, part_e.bit)
# and save them to D:/vivado_program/lab3/
set proj_dir [get_property DIRECTORY [current_project]]
set proj_name [get_property NAME [current_project]]
set impl_dir "${proj_dir}/${proj_name}.runs/impl_1"

# 1. Build Part d bitstream
puts "Building Part d bitstream..."
source "D:/vivado_program/lab3/use_part_d.tcl"
catch {reset_run synth_1}
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if {[file exists "${impl_dir}/part_d_wrapper.bit"]} {
    file copy -force "${impl_dir}/part_d_wrapper.bit" "D:/vivado_program/lab3/part_d.bit"
    puts "Saved part_d.bit to D:/vivado_program/lab3/part_d.bit"
} else {
    error "Failed to generate part_d_wrapper.bit!"
}

# 2. Build Part e bitstream
puts "Building Part e bitstream..."
source "D:/vivado_program/lab3/use_part_e.tcl"
catch {reset_run synth_1}
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if {[file exists "${impl_dir}/part_e_wrapper.bit"]} {
    file copy -force "${impl_dir}/part_e_wrapper.bit" "D:/vivado_program/lab3/part_e.bit"
    puts "Saved part_e.bit to D:/vivado_program/lab3/part_e.bit"
} else {
    error "Failed to generate part_e_wrapper.bit!"
}

# Switch back to Part d as active top
source "D:/vivado_program/lab3/use_part_d.tcl"

puts "=================================================================="
puts "BOTH BITSTREAMS ARE READY in D:/vivado_program/lab3/ :"
puts "  1. D:/vivado_program/lab3/part_d.bit"
puts "  2. D:/vivado_program/lab3/part_e.bit"
puts "In 'Program Device', click '...' next to Bitstream file to pick either!"
puts "=================================================================="
