# ==============================================================================
# Lab 3 - Part e: 6-bit Binary (0~63) to 2-Digit BCD (00~63) Converter
# Architecture: 3-Stage Double Dabble (Shift-and-Add-3) + Dual 7-Seg + BCD LEDs
#   - Uses ONLY teacher's XUP_LIB IP blocks (no IF-ELSE, no CASE)
#   - Displays decimal on HEX1 (tens) & HEX0 (ones) AND outputs 8-bit BCD on LD1
# Run in Vivado Tcl Console: source D:/vivado_program/lab3/create_part_e.tcl
# ==============================================================================

set bd_name "part_e"
set proj_dir [get_property DIRECTORY [current_project]]
set proj_name [get_property NAME [current_project]]

# 0. Ensure teacher's XUP_LIB IP repository is registered
set xup_repo "D:/vivado/Install Vivado/XUP_LIB"
set cur_repos [get_property ip_repo_paths [current_project]]
if {[lsearch -exact $cur_repos $xup_repo] < 0} {
    lappend cur_repos $xup_repo
    set_property ip_repo_paths $cur_repos [current_project]
    update_ip_catalog -rebuild
}

# Remove empty default design_1.bd if present
if {[get_files -quiet "design_1.bd"] ne ""} {
    set old_bd [get_bd_designs -quiet "design_1"]
    if {$old_bd ne ""} { catch {close_bd_design $old_bd} }
    catch {remove_files [get_files -quiet "design_1_wrapper.v"]}
    catch {remove_files [get_files -quiet "design_1.bd"]}
    catch {file delete -force "${proj_dir}/${proj_name}.srcs/sources_1/bd/design_1"}
}

# Clean rebuild if part_e.bd already exists
if {[get_files -quiet "${bd_name}.bd"] ne ""} {
    set old_bd [get_bd_designs -quiet $bd_name]
    if {$old_bd ne ""} { catch {close_bd_design $old_bd} }
    catch {remove_files [get_files -quiet "${bd_name}_wrapper.v"]}
    catch {remove_files [get_files -quiet "${bd_name}.bd"]}
    catch {file delete -force "${proj_dir}/${proj_name}.srcs/sources_1/bd/${bd_name}"}
    catch {file delete -force "${proj_dir}/${proj_name}.ip_user_files/bd/${bd_name}"}
}

create_bd_design $bd_name
current_bd_design $bd_name

# ------------------------------------------------------------------------------
# Helper Procedures (100% XUP_LIB Gates, Organized as Hierarchical Cells)
# ------------------------------------------------------------------------------

# Constant 0 (in & ~in) and Constant 1 (in | ~in) using XUP_LIB gates
proc build_const_gen { name } {
    create_bd_cell -type hier $name
    create_bd_pin -dir I "${name}/in_ref"
    create_bd_pin -dir O "${name}/const0"
    create_bd_pin -dir O "${name}/const1"

    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  "${name}/inv_ref"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_const0"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  "${name}/or2_const1"

    connect_bd_net [get_bd_pins "${name}/in_ref"] \
        [get_bd_pins "${name}/inv_ref/a"] \
        [get_bd_pins "${name}/and2_const0/a"] \
        [get_bd_pins "${name}/or2_const1/a"]
    connect_bd_net [get_bd_pins "${name}/inv_ref/y"] \
        [get_bd_pins "${name}/and2_const0/b"] \
        [get_bd_pins "${name}/or2_const1/b"]
    connect_bd_net [get_bd_pins "${name}/and2_const0/y"] [get_bd_pins "${name}/const0"]
    connect_bd_net [get_bd_pins "${name}/or2_const1/y"]  [get_bd_pins "${name}/const1"]
}

# Double Dabble Stage 1 (3-bit input 0..7 -> Add-3 if >= 5 -> 4-bit output y3..y0)
#   y3 = a2 * (a1 + a0)
#   y2 = a2 * ~a1 * ~a0
#   y1 = a1 * (~a2 + a0)
#   y0 = (~a2 * a0) + (a2 * a1 * ~a0)
proc build_dd_stage1 { name } {
    create_bd_cell -type hier $name
    create_bd_pin -dir I "${name}/a2"
    create_bd_pin -dir I "${name}/a1"
    create_bd_pin -dir I "${name}/a0"
    create_bd_pin -dir O "${name}/y3"
    create_bd_pin -dir O "${name}/y2"
    create_bd_pin -dir O "${name}/y1"
    create_bd_pin -dir O "${name}/y0"

    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  "${name}/inv_a2"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  "${name}/inv_a1"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  "${name}/inv_a0"

    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  "${name}/or_a1a0"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and_y3"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 "${name}/and3_y2"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  "${name}/or_y1"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and_y1"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_y0a"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 "${name}/and3_y0b"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  "${name}/or_y0"

    connect_bd_net [get_bd_pins "${name}/a2"] \
        [get_bd_pins "${name}/inv_a2/a"] \
        [get_bd_pins "${name}/and_y3/a"] \
        [get_bd_pins "${name}/and3_y2/a"] \
        [get_bd_pins "${name}/and3_y0b/a"]
    connect_bd_net [get_bd_pins "${name}/a1"] \
        [get_bd_pins "${name}/inv_a1/a"] \
        [get_bd_pins "${name}/or_a1a0/a"] \
        [get_bd_pins "${name}/and_y1/a"] \
        [get_bd_pins "${name}/and3_y0b/b"]
    connect_bd_net [get_bd_pins "${name}/a0"] \
        [get_bd_pins "${name}/inv_a0/a"] \
        [get_bd_pins "${name}/or_a1a0/b"] \
        [get_bd_pins "${name}/or_y1/b"] \
        [get_bd_pins "${name}/and2_y0a/b"]

    connect_bd_net [get_bd_pins "${name}/inv_a2/y"] \
        [get_bd_pins "${name}/or_y1/a"] \
        [get_bd_pins "${name}/and2_y0a/a"]
    connect_bd_net [get_bd_pins "${name}/inv_a1/y"] [get_bd_pins "${name}/and3_y2/b"]
    connect_bd_net [get_bd_pins "${name}/inv_a0/y"] \
        [get_bd_pins "${name}/and3_y2/c"] \
        [get_bd_pins "${name}/and3_y0b/c"]

    connect_bd_net [get_bd_pins "${name}/or_a1a0/y"]  [get_bd_pins "${name}/and_y3/b"]
    connect_bd_net [get_bd_pins "${name}/or_y1/y"]    [get_bd_pins "${name}/and_y1/b"]
    connect_bd_net [get_bd_pins "${name}/and2_y0a/y"] [get_bd_pins "${name}/or_y0/a"]
    connect_bd_net [get_bd_pins "${name}/and3_y0b/y"] [get_bd_pins "${name}/or_y0/b"]

    connect_bd_net [get_bd_pins "${name}/and_y3/y"]  [get_bd_pins "${name}/y3"]
    connect_bd_net [get_bd_pins "${name}/and3_y2/y"] [get_bd_pins "${name}/y2"]
    connect_bd_net [get_bd_pins "${name}/and_y1/y"]  [get_bd_pins "${name}/y1"]
    connect_bd_net [get_bd_pins "${name}/or_y0/y"]   [get_bd_pins "${name}/y0"]
}

# Double Dabble Full Add-3-if->=5 Stage (4-bit input 0..9 -> 4-bit output y3..y0)
#   y3 = a3 + a2 * (a1 + a0)
#   y2 = (a3 * a0) + (a2 * ~a1 * ~a0)
#   y1 = (a3 * ~a0) + (~a2 * a1) + (a1 * a0)
#   y0 = (~a3 * ~a2 * a0) + (a3 * ~a0) + (a2 * a1 * ~a0)
proc build_dd_stage_full { name } {
    create_bd_cell -type hier $name
    create_bd_pin -dir I "${name}/a3"
    create_bd_pin -dir I "${name}/a2"
    create_bd_pin -dir I "${name}/a1"
    create_bd_pin -dir I "${name}/a0"
    create_bd_pin -dir O "${name}/y3"
    create_bd_pin -dir O "${name}/y2"
    create_bd_pin -dir O "${name}/y1"
    create_bd_pin -dir O "${name}/y0"

    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  "${name}/inv_a3"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  "${name}/inv_a2"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  "${name}/inv_a1"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  "${name}/inv_a0"

    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  "${name}/or_a1a0"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and_y3"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  "${name}/or_y3"

    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_y2a"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 "${name}/and3_y2b"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  "${name}/or_y2"

    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_y1a"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_y1b"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_y1c"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0  "${name}/or3_y1"

    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 "${name}/and3_y0a"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 "${name}/and3_y0c"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0  "${name}/or3_y0"

    connect_bd_net [get_bd_pins "${name}/a3"] \
        [get_bd_pins "${name}/inv_a3/a"] \
        [get_bd_pins "${name}/or_y3/a"] \
        [get_bd_pins "${name}/and2_y2a/a"] \
        [get_bd_pins "${name}/and2_y1a/a"]
    connect_bd_net [get_bd_pins "${name}/a2"] \
        [get_bd_pins "${name}/inv_a2/a"] \
        [get_bd_pins "${name}/and_y3/a"] \
        [get_bd_pins "${name}/and3_y2b/a"] \
        [get_bd_pins "${name}/and3_y0c/a"]
    connect_bd_net [get_bd_pins "${name}/a1"] \
        [get_bd_pins "${name}/inv_a1/a"] \
        [get_bd_pins "${name}/or_a1a0/a"] \
        [get_bd_pins "${name}/and2_y1b/b"] \
        [get_bd_pins "${name}/and2_y1c/a"] \
        [get_bd_pins "${name}/and3_y0c/b"]
    connect_bd_net [get_bd_pins "${name}/a0"] \
        [get_bd_pins "${name}/inv_a0/a"] \
        [get_bd_pins "${name}/or_a1a0/b"] \
        [get_bd_pins "${name}/and2_y2a/b"] \
        [get_bd_pins "${name}/and2_y1c/b"] \
        [get_bd_pins "${name}/and3_y0a/c"]

    connect_bd_net [get_bd_pins "${name}/inv_a3/y"] [get_bd_pins "${name}/and3_y0a/a"]
    connect_bd_net [get_bd_pins "${name}/inv_a2/y"] \
        [get_bd_pins "${name}/and2_y1b/a"] \
        [get_bd_pins "${name}/and3_y0a/b"]
    connect_bd_net [get_bd_pins "${name}/inv_a1/y"] [get_bd_pins "${name}/and3_y2b/b"]
    connect_bd_net [get_bd_pins "${name}/inv_a0/y"] \
        [get_bd_pins "${name}/and3_y2b/c"] \
        [get_bd_pins "${name}/and2_y1a/b"] \
        [get_bd_pins "${name}/and3_y0c/c"]

    # y3
    connect_bd_net [get_bd_pins "${name}/or_a1a0/y"] [get_bd_pins "${name}/and_y3/b"]
    connect_bd_net [get_bd_pins "${name}/and_y3/y"]  [get_bd_pins "${name}/or_y3/b"]
    connect_bd_net [get_bd_pins "${name}/or_y3/y"]   [get_bd_pins "${name}/y3"]

    # y2
    connect_bd_net [get_bd_pins "${name}/and2_y2a/y"] [get_bd_pins "${name}/or_y2/a"]
    connect_bd_net [get_bd_pins "${name}/and3_y2b/y"] [get_bd_pins "${name}/or_y2/b"]
    connect_bd_net [get_bd_pins "${name}/or_y2/y"]    [get_bd_pins "${name}/y2"]

    # y1 & shared term and2_y1a (a3 * ~a0)
    connect_bd_net [get_bd_pins "${name}/and2_y1a/y"] \
        [get_bd_pins "${name}/or3_y1/a"] \
        [get_bd_pins "${name}/or3_y0/b"]
    connect_bd_net [get_bd_pins "${name}/and2_y1b/y"] [get_bd_pins "${name}/or3_y1/b"]
    connect_bd_net [get_bd_pins "${name}/and2_y1c/y"] [get_bd_pins "${name}/or3_y1/c"]
    connect_bd_net [get_bd_pins "${name}/or3_y1/y"]   [get_bd_pins "${name}/y1"]

    # y0
    connect_bd_net [get_bd_pins "${name}/and3_y0a/y"] [get_bd_pins "${name}/or3_y0/a"]
    connect_bd_net [get_bd_pins "${name}/and3_y0c/y"] [get_bd_pins "${name}/or3_y0/c"]
    connect_bd_net [get_bd_pins "${name}/or3_y0/y"]   [get_bd_pins "${name}/y0"]
}

# 4-bit BCD (0~9) to Active-High 7-Segment Decoder (from Lab 1 & Lab 2)
proc build_seg7_decoder { name } {
    create_bd_cell -type hier $name
    for {set i 0} {$i < 4} {incr i} {
        create_bd_pin -dir I "${name}/m${i}"
    }
    for {set i 0} {$i < 7} {incr i} {
        create_bd_pin -dir O "${name}/seg${i}"
    }

    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 "${name}/inv_m2"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 "${name}/inv_m1"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 "${name}/inv_m0"

    connect_bd_net [get_bd_pins "${name}/m2"] [get_bd_pins "${name}/inv_m2/a"]
    connect_bd_net [get_bd_pins "${name}/m1"] [get_bd_pins "${name}/inv_m1/a"]
    connect_bd_net [get_bd_pins "${name}/m0"] [get_bd_pins "${name}/inv_m0/a"]

    # Segment 0 (a)
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_0"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_1"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0  "${name}/or4_0"

    connect_bd_net [get_bd_pins "${name}/m2"]       [get_bd_pins "${name}/and2_0/a"]
    connect_bd_net [get_bd_pins "${name}/m0"]       [get_bd_pins "${name}/and2_0/b"]
    connect_bd_net [get_bd_pins "${name}/inv_m2/y"] [get_bd_pins "${name}/and2_1/a"]
    connect_bd_net [get_bd_pins "${name}/inv_m0/y"] [get_bd_pins "${name}/and2_1/b"]
    connect_bd_net [get_bd_pins "${name}/m3"]       [get_bd_pins "${name}/or4_0/a"]
    connect_bd_net [get_bd_pins "${name}/m1"]       [get_bd_pins "${name}/or4_0/b"]
    connect_bd_net [get_bd_pins "${name}/and2_0/y"] [get_bd_pins "${name}/or4_0/c"]
    connect_bd_net [get_bd_pins "${name}/and2_1/y"] [get_bd_pins "${name}/or4_0/d"]
    connect_bd_net [get_bd_pins "${name}/or4_0/y"]  [get_bd_pins "${name}/seg0"]

    # Segment 1 (b)
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_2"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_3"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0  "${name}/or3_0"

    connect_bd_net [get_bd_pins "${name}/inv_m1/y"] [get_bd_pins "${name}/and2_2/a"]
    connect_bd_net [get_bd_pins "${name}/inv_m0/y"] [get_bd_pins "${name}/and2_2/b"]
    connect_bd_net [get_bd_pins "${name}/m1"]       [get_bd_pins "${name}/and2_3/a"]
    connect_bd_net [get_bd_pins "${name}/m0"]       [get_bd_pins "${name}/and2_3/b"]
    connect_bd_net [get_bd_pins "${name}/inv_m2/y"] [get_bd_pins "${name}/or3_0/a"]
    connect_bd_net [get_bd_pins "${name}/and2_2/y"] [get_bd_pins "${name}/or3_0/b"]
    connect_bd_net [get_bd_pins "${name}/and2_3/y"] [get_bd_pins "${name}/or3_0/c"]
    connect_bd_net [get_bd_pins "${name}/or3_0/y"]  [get_bd_pins "${name}/seg1"]

    # Segment 2 (c)
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 "${name}/or3_1"

    connect_bd_net [get_bd_pins "${name}/m2"]       [get_bd_pins "${name}/or3_1/a"]
    connect_bd_net [get_bd_pins "${name}/inv_m1/y"] [get_bd_pins "${name}/or3_1/b"]
    connect_bd_net [get_bd_pins "${name}/m0"]       [get_bd_pins "${name}/or3_1/c"]
    connect_bd_net [get_bd_pins "${name}/or3_1/y"]  [get_bd_pins "${name}/seg2"]

    # Segment 3 (d)
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_4"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_5"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_6"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 "${name}/and3_0"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or5:1.0  "${name}/or5_0"

    connect_bd_net [get_bd_pins "${name}/inv_m2/y"] [get_bd_pins "${name}/and2_4/a"]
    connect_bd_net [get_bd_pins "${name}/inv_m0/y"] [get_bd_pins "${name}/and2_4/b"]
    connect_bd_net [get_bd_pins "${name}/inv_m2/y"] [get_bd_pins "${name}/and2_5/a"]
    connect_bd_net [get_bd_pins "${name}/m1"]       [get_bd_pins "${name}/and2_5/b"]
    connect_bd_net [get_bd_pins "${name}/m1"]       [get_bd_pins "${name}/and2_6/a"]
    connect_bd_net [get_bd_pins "${name}/inv_m0/y"] [get_bd_pins "${name}/and2_6/b"]
    connect_bd_net [get_bd_pins "${name}/m2"]       [get_bd_pins "${name}/and3_0/a"]
    connect_bd_net [get_bd_pins "${name}/inv_m1/y"] [get_bd_pins "${name}/and3_0/b"]
    connect_bd_net [get_bd_pins "${name}/m0"]       [get_bd_pins "${name}/and3_0/c"]
    connect_bd_net [get_bd_pins "${name}/m3"]       [get_bd_pins "${name}/or5_0/a"]
    connect_bd_net [get_bd_pins "${name}/and2_4/y"] [get_bd_pins "${name}/or5_0/b"]
    connect_bd_net [get_bd_pins "${name}/and2_5/y"] [get_bd_pins "${name}/or5_0/c"]
    connect_bd_net [get_bd_pins "${name}/and2_6/y"] [get_bd_pins "${name}/or5_0/d"]
    connect_bd_net [get_bd_pins "${name}/and3_0/y"] [get_bd_pins "${name}/or5_0/e"]
    connect_bd_net [get_bd_pins "${name}/or5_0/y"]  [get_bd_pins "${name}/seg3"]

    # Segment 4 (e)
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_7"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_8"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  "${name}/or2_0"

    connect_bd_net [get_bd_pins "${name}/inv_m2/y"] [get_bd_pins "${name}/and2_7/a"]
    connect_bd_net [get_bd_pins "${name}/inv_m0/y"] [get_bd_pins "${name}/and2_7/b"]
    connect_bd_net [get_bd_pins "${name}/m1"]       [get_bd_pins "${name}/and2_8/a"]
    connect_bd_net [get_bd_pins "${name}/inv_m0/y"] [get_bd_pins "${name}/and2_8/b"]
    connect_bd_net [get_bd_pins "${name}/and2_7/y"] [get_bd_pins "${name}/or2_0/a"]
    connect_bd_net [get_bd_pins "${name}/and2_8/y"] [get_bd_pins "${name}/or2_0/b"]
    connect_bd_net [get_bd_pins "${name}/or2_0/y"]  [get_bd_pins "${name}/seg4"]

    # Segment 5 (f)
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_9"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_10"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_11"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0  "${name}/or4_1"

    connect_bd_net [get_bd_pins "${name}/inv_m1/y"]  [get_bd_pins "${name}/and2_9/a"]
    connect_bd_net [get_bd_pins "${name}/inv_m0/y"]  [get_bd_pins "${name}/and2_9/b"]
    connect_bd_net [get_bd_pins "${name}/m2"]        [get_bd_pins "${name}/and2_10/a"]
    connect_bd_net [get_bd_pins "${name}/inv_m1/y"]  [get_bd_pins "${name}/and2_10/b"]
    connect_bd_net [get_bd_pins "${name}/m2"]        [get_bd_pins "${name}/and2_11/a"]
    connect_bd_net [get_bd_pins "${name}/inv_m0/y"]  [get_bd_pins "${name}/and2_11/b"]
    connect_bd_net [get_bd_pins "${name}/m3"]        [get_bd_pins "${name}/or4_1/a"]
    connect_bd_net [get_bd_pins "${name}/and2_9/y"]  [get_bd_pins "${name}/or4_1/b"]
    connect_bd_net [get_bd_pins "${name}/and2_10/y"] [get_bd_pins "${name}/or4_1/c"]
    connect_bd_net [get_bd_pins "${name}/and2_11/y"] [get_bd_pins "${name}/or4_1/d"]
    connect_bd_net [get_bd_pins "${name}/or4_1/y"]   [get_bd_pins "${name}/seg5"]

    # Segment 6 (g)
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_12"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_13"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/and2_14"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0  "${name}/or4_2"

    connect_bd_net [get_bd_pins "${name}/inv_m2/y"]  [get_bd_pins "${name}/and2_12/a"]
    connect_bd_net [get_bd_pins "${name}/m1"]        [get_bd_pins "${name}/and2_12/b"]
    connect_bd_net [get_bd_pins "${name}/m2"]        [get_bd_pins "${name}/and2_13/a"]
    connect_bd_net [get_bd_pins "${name}/inv_m1/y"]  [get_bd_pins "${name}/and2_13/b"]
    connect_bd_net [get_bd_pins "${name}/m1"]        [get_bd_pins "${name}/and2_14/a"]
    connect_bd_net [get_bd_pins "${name}/inv_m0/y"]  [get_bd_pins "${name}/and2_14/b"]
    connect_bd_net [get_bd_pins "${name}/m3"]        [get_bd_pins "${name}/or4_2/a"]
    connect_bd_net [get_bd_pins "${name}/and2_12/y"] [get_bd_pins "${name}/or4_2/b"]
    connect_bd_net [get_bd_pins "${name}/and2_13/y"] [get_bd_pins "${name}/or4_2/c"]
    connect_bd_net [get_bd_pins "${name}/and2_14/y"] [get_bd_pins "${name}/or4_2/d"]
    connect_bd_net [get_bd_pins "${name}/or4_2/y"]   [get_bd_pins "${name}/seg6"]
}

# ------------------------------------------------------------------------------
# 1. Top-Level Ports
# ------------------------------------------------------------------------------
for {set i 0} {$i < 6} {incr i} {
    create_bd_port -dir I "sw${i}"
}
for {set i 0} {$i < 7} {incr i} {
    create_bd_port -dir O "d1_${i}"
    create_bd_port -dir O "d0_${i}"
}
create_bd_port -dir O seg_d1
create_bd_port -dir O seg_d0

for {set i 0} {$i < 4} {incr i} {
    create_bd_port -dir O "bcd_o${i}"
    create_bd_port -dir O "bcd_t${i}"
}

# ------------------------------------------------------------------------------
# 2. Instantiate Hierarchical Blocks
# ------------------------------------------------------------------------------
build_const_gen     "const_gen"
build_dd_stage1     "dd_stage1"
build_dd_stage_full "dd_stage2"
build_dd_stage_full "dd_stage3"
build_seg7_decoder  "seg7_dec_tens"
build_seg7_decoder  "seg7_dec_ones"

# ------------------------------------------------------------------------------
# 3. Top-Level Interconnections
# ------------------------------------------------------------------------------
# Constants & sw0 (LSB = o0)
connect_bd_net [get_bd_ports sw0] \
    [get_bd_pins const_gen/in_ref] \
    [get_bd_pins seg7_dec_ones/m0] \
    [get_bd_ports bcd_o0]

connect_bd_net [get_bd_pins const_gen/const0] \
    [get_bd_pins seg7_dec_tens/m3] \
    [get_bd_ports bcd_t3]

connect_bd_net [get_bd_pins const_gen/const1] \
    [get_bd_ports seg_d1] \
    [get_bd_ports seg_d0]

# Double Dabble Stage 1: (0, b5, b4, b3) -> (t2, p2, p1, p0)
connect_bd_net [get_bd_ports sw5] [get_bd_pins dd_stage1/a2]
connect_bd_net [get_bd_ports sw4] [get_bd_pins dd_stage1/a1]
connect_bd_net [get_bd_ports sw3] [get_bd_pins dd_stage1/a0]

connect_bd_net [get_bd_pins dd_stage1/y3] \
    [get_bd_pins seg7_dec_tens/m2] \
    [get_bd_ports bcd_t2]

# Double Dabble Stage 2: (p2, p1, p0, b2) -> (t1, q2, q1, q0)
connect_bd_net [get_bd_pins dd_stage1/y2] [get_bd_pins dd_stage2/a3]
connect_bd_net [get_bd_pins dd_stage1/y1] [get_bd_pins dd_stage2/a2]
connect_bd_net [get_bd_pins dd_stage1/y0] [get_bd_pins dd_stage2/a1]
connect_bd_net [get_bd_ports sw2]         [get_bd_pins dd_stage2/a0]

connect_bd_net [get_bd_pins dd_stage2/y3] \
    [get_bd_pins seg7_dec_tens/m1] \
    [get_bd_ports bcd_t1]

# Double Dabble Stage 3: (q2, q1, q0, b1) -> (t0, o3, o2, o1)
connect_bd_net [get_bd_pins dd_stage2/y2] [get_bd_pins dd_stage3/a3]
connect_bd_net [get_bd_pins dd_stage2/y1] [get_bd_pins dd_stage3/a2]
connect_bd_net [get_bd_pins dd_stage2/y0] [get_bd_pins dd_stage3/a1]
connect_bd_net [get_bd_ports sw1]         [get_bd_pins dd_stage3/a0]

connect_bd_net [get_bd_pins dd_stage3/y3] \
    [get_bd_pins seg7_dec_tens/m0] \
    [get_bd_ports bcd_t0]
connect_bd_net [get_bd_pins dd_stage3/y2] \
    [get_bd_pins seg7_dec_ones/m3] \
    [get_bd_ports bcd_o3]
connect_bd_net [get_bd_pins dd_stage3/y1] \
    [get_bd_pins seg7_dec_ones/m2] \
    [get_bd_ports bcd_o2]
connect_bd_net [get_bd_pins dd_stage3/y0] \
    [get_bd_pins seg7_dec_ones/m1] \
    [get_bd_ports bcd_o1]

# 7-Segment outputs (HEX0 = Ones, HEX1 = Tens)
for {set i 0} {$i < 7} {incr i} {
    connect_bd_net [get_bd_pins "seg7_dec_ones/seg${i}"] [get_bd_ports "d0_${i}"]
    connect_bd_net [get_bd_pins "seg7_dec_tens/seg${i}"] [get_bd_ports "d1_${i}"]
}

# ------------------------------------------------------------------------------
# 4. Layout, Validate, Global Synthesis Mode, Wrapper, and XDC
# ------------------------------------------------------------------------------
regenerate_bd_layout
validate_bd_design
save_bd_design

set bd_file [get_files "${bd_name}.bd"]
set_property synth_checkpoint_mode None $bd_file

make_wrapper -files $bd_file -top
add_files -norecurse "${proj_dir}/${proj_name}.srcs/sources_1/bd/${bd_name}/hdl/${bd_name}_wrapper.v"
update_compile_order -fileset sources_1
set_property top "${bd_name}_wrapper" [current_fileset]
update_compile_order -fileset sources_1

set xdc_dir "${proj_dir}/${proj_name}.srcs/constrs_1/new"
file mkdir $xdc_dir
file copy -force "D:/vivado_program/lab3/part_e.xdc" "${xdc_dir}/part_e.xdc"
if {[llength [get_files -quiet -of_objects [get_filesets constrs_1] "*part_e.xdc"]] == 0} {
    add_files -fileset constrs_1 -norecurse "${xdc_dir}/part_e.xdc"
}
foreach xdc_f [get_files -of_objects [get_filesets constrs_1] *.xdc] {
    if {[string match "*part_e.xdc" $xdc_f]} {
        set_property USED_IN_SYNTHESIS true $xdc_f
        set_property USED_IN_IMPLEMENTATION true $xdc_f
    } else {
        set_property USED_IN_SYNTHESIS false $xdc_f
        set_property USED_IN_IMPLEMENTATION false $xdc_f
    }
}

puts "=================================================================="
puts "Lab 3 Part e (6-bit Binary to 2-Digit BCD) DONE!"
puts "  Active Top Module : part_e_wrapper"
puts "  Active Constraint : part_e.xdc"
puts "=================================================================="
