# Quick switch active Top Module and Constraints to Part e (6-bit Binary to 2-Digit BCD)
set proj_dir [get_property DIRECTORY [current_project]]
set proj_name [get_property NAME [current_project]]
set impl_dir "${proj_dir}/${proj_name}.runs/impl_1"

# Backup any existing bitstreams in impl_1 before switching
foreach p {part_d part_e} {
    if {[file exists "${impl_dir}/${p}_wrapper.bit"]} {
        file copy -force "${impl_dir}/${p}_wrapper.bit" "D:/vivado_program/lab3/${p}.bit"
    }
}

set constrs_dir "${proj_dir}/${proj_name}.srcs/constrs_1/new"
file mkdir $constrs_dir

foreach xdc_name {part_d.xdc part_e.xdc} {
    set src_xdc "D:/vivado_program/lab3/${xdc_name}"
    set dst_xdc "${constrs_dir}/${xdc_name}"
    if {[file exists $src_xdc]} {
        file copy -force $src_xdc $dst_xdc
    }
}

foreach f [get_files -of_objects [get_filesets constrs_1]] {
    set_property USED_IN_SYNTHESIS false $f
    set_property USED_IN_IMPLEMENTATION false $f
}

set active_xdc [get_files -quiet -of_objects [get_filesets constrs_1] "*part_e.xdc"]
if {[llength $active_xdc] == 0} {
    add_files -fileset constrs_1 -norecurse "${constrs_dir}/part_e.xdc"
    set active_xdc [get_files -quiet -of_objects [get_filesets constrs_1] "*part_e.xdc"]
}
set_property USED_IN_SYNTHESIS true $active_xdc
set_property USED_IN_IMPLEMENTATION true $active_xdc

update_compile_order -fileset sources_1
set_property top part_e_wrapper [get_filesets sources_1]
update_compile_order -fileset sources_1

set bd_file [get_files -quiet "*part_e.bd"]
if {[llength $bd_file] > 0} {
    open_bd_design [lindex $bd_file 0]
    regenerate_bd_layout
    save_bd_design
}

puts "=================================================================="
puts "Switched to Part e!"
puts "  Active Top Module : part_e_wrapper"
puts "  Active Constraint : part_e.xdc"
puts "  Next Step         : Click 'Generate Bitstream' in Flow Navigator"
puts "=================================================================="
