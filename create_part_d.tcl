# ==============================================================================
# Lab 3 - Part d: 2-Digit BCD Adder (00+00 ~ 99+99 -> LED hundred, HEX1, HEX0)
# Architecture: Two cascaded 1-Digit Speculative "+6" BCD Adders (NO Comparator!)
#   - Uses ONLY teacher's XUP_LIB IP blocks (no IF-ELSE, no CASE, no Comparator)
#   - Hundreds digit output: LED (LD1_0 = K3), since clock divider is not used
# Run in Vivado Tcl Console: source D:/vivado_program/lab3/create_part_d.tcl
# ==============================================================================

set bd_name "part_d"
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

# Clean rebuild if part_d.bd already exists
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
# Helper Procedures (100% XUP_LIB Gates & MUXes, Organized as Hierarchical Cells)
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

# 4-bit Ripple-Carry Adder (from Lab 2 Part b)
proc build_rca4 { p } {
    create_bd_cell -type hier $p
    for {set i 0} {$i < 4} {incr i} {
        create_bd_pin -dir I "${p}/a${i}"
        create_bd_pin -dir I "${p}/b${i}"
        create_bd_pin -dir O "${p}/s${i}"
    }
    create_bd_pin -dir I "${p}/cin"
    create_bd_pin -dir O "${p}/cout"

    for {set i 0} {$i < 4} {incr i} {
        create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 "${p}/fa${i}_xor1"
        create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 "${p}/fa${i}_xor2"
        create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${p}/fa${i}_and1"
        create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${p}/fa${i}_and2"
        create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  "${p}/fa${i}_or"

        connect_bd_net [get_bd_pins "${p}/a${i}"] \
            [get_bd_pins "${p}/fa${i}_xor1/a"] \
            [get_bd_pins "${p}/fa${i}_and1/a"]
        connect_bd_net [get_bd_pins "${p}/b${i}"] \
            [get_bd_pins "${p}/fa${i}_xor1/b"] \
            [get_bd_pins "${p}/fa${i}_and1/b"]
        connect_bd_net [get_bd_pins "${p}/fa${i}_xor1/y"] \
            [get_bd_pins "${p}/fa${i}_xor2/a"] \
            [get_bd_pins "${p}/fa${i}_and2/a"]
        connect_bd_net [get_bd_pins "${p}/fa${i}_and1/y"] [get_bd_pins "${p}/fa${i}_or/a"]
        connect_bd_net [get_bd_pins "${p}/fa${i}_and2/y"] [get_bd_pins "${p}/fa${i}_or/b"]
        connect_bd_net [get_bd_pins "${p}/fa${i}_xor2/y"] [get_bd_pins "${p}/s${i}"]
    }

    connect_bd_net [get_bd_pins "${p}/cin"] \
        [get_bd_pins "${p}/fa0_xor2/b"] \
        [get_bd_pins "${p}/fa0_and2/b"]
    connect_bd_net [get_bd_pins "${p}/fa0_or/y"] \
        [get_bd_pins "${p}/fa1_xor2/b"] \
        [get_bd_pins "${p}/fa1_and2/b"]
    connect_bd_net [get_bd_pins "${p}/fa1_or/y"] \
        [get_bd_pins "${p}/fa2_xor2/b"] \
        [get_bd_pins "${p}/fa2_and2/b"]
    connect_bd_net [get_bd_pins "${p}/fa2_or/y"] \
        [get_bd_pins "${p}/fa3_xor2/b"] \
        [get_bd_pins "${p}/fa3_and2/b"]
    connect_bd_net [get_bd_pins "${p}/fa3_or/y"] [get_bd_pins "${p}/cout"]
}

# 1-Digit Speculative "+6" BCD Adder (NO Comparator!)
#   1) rca_add  : (c1, Z[3:0]) = A[3:0] + B[3:0] + cin
#   2) rca_plus6: (c2, W[3:0]) = Z[3:0] + 4'b0110 (6)
#   3) cout     = c1 OR c2  (pure carry propagation, zero comparator!)
#   4) S[3:0]   = (cout == 0) ? Z[3:0] : W[3:0]  via XUP 2-to-1 MUXes
proc build_bcd_adder_1digit { name } {
    create_bd_cell -type hier $name
    for {set i 0} {$i < 4} {incr i} {
        create_bd_pin -dir I "${name}/a${i}"
        create_bd_pin -dir I "${name}/b${i}"
        create_bd_pin -dir O "${name}/s${i}"
    }
    create_bd_pin -dir I "${name}/cin"
    create_bd_pin -dir I "${name}/const0"
    create_bd_pin -dir I "${name}/const1"
    create_bd_pin -dir O "${name}/cout"

    build_rca4 "${name}/rca_add"
    build_rca4 "${name}/rca_plus6"

    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 "${name}/or2_cout"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 "${name}/inv_cout"
    for {set i 0} {$i < 4} {incr i} {
        create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/mux${i}_and0"
        create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "${name}/mux${i}_and1"
        create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  "${name}/mux${i}_or"
    }

    # Connect A, B, cin to rca_add
    for {set i 0} {$i < 4} {incr i} {
        connect_bd_net [get_bd_pins "${name}/a${i}"] [get_bd_pins "${name}/rca_add/a${i}"]
        connect_bd_net [get_bd_pins "${name}/b${i}"] [get_bd_pins "${name}/rca_add/b${i}"]
    }
    connect_bd_net [get_bd_pins "${name}/cin"] [get_bd_pins "${name}/rca_add/cin"]

    # Connect rca_add sum Z[3:0] -> rca_plus6 A[3:0] and mux in0 (when cout=0)
    for {set i 0} {$i < 4} {incr i} {
        connect_bd_net [get_bd_pins "${name}/rca_add/s${i}"] \
            [get_bd_pins "${name}/rca_plus6/a${i}"] \
            [get_bd_pins "${name}/mux${i}_and0/b"]
    }

    # Constant +6 (0110) and cin=0 into rca_plus6
    connect_bd_net [get_bd_pins "${name}/const0"] \
        [get_bd_pins "${name}/rca_plus6/b0"] \
        [get_bd_pins "${name}/rca_plus6/b3"] \
        [get_bd_pins "${name}/rca_plus6/cin"]
    connect_bd_net [get_bd_pins "${name}/const1"] \
        [get_bd_pins "${name}/rca_plus6/b1"] \
        [get_bd_pins "${name}/rca_plus6/b2"]

    # Connect rca_plus6 sum W[3:0] -> mux in1 (when cout=1), and mux outputs -> s0..s3
    for {set i 0} {$i < 4} {incr i} {
        connect_bd_net [get_bd_pins "${name}/rca_plus6/s${i}"] [get_bd_pins "${name}/mux${i}_and1/b"]
        connect_bd_net [get_bd_pins "${name}/mux${i}_and0/y"]  [get_bd_pins "${name}/mux${i}_or/a"]
        connect_bd_net [get_bd_pins "${name}/mux${i}_and1/y"]  [get_bd_pins "${name}/mux${i}_or/b"]
        connect_bd_net [get_bd_pins "${name}/mux${i}_or/y"]    [get_bd_pins "${name}/s${i}"]
    }

    # Decimal carry out: cout = c1 OR c2 -> drives 2-to-1 MUX select & block cout
    connect_bd_net [get_bd_pins "${name}/rca_add/cout"]   [get_bd_pins "${name}/or2_cout/a"]
    connect_bd_net [get_bd_pins "${name}/rca_plus6/cout"] [get_bd_pins "${name}/or2_cout/b"]
    connect_bd_net [get_bd_pins "${name}/or2_cout/y"] \
        [get_bd_pins "${name}/cout"] \
        [get_bd_pins "${name}/inv_cout/a"] \
        [get_bd_pins "${name}/mux0_and1/a"] \
        [get_bd_pins "${name}/mux1_and1/a"] \
        [get_bd_pins "${name}/mux2_and1/a"] \
        [get_bd_pins "${name}/mux3_and1/a"]
    connect_bd_net [get_bd_pins "${name}/inv_cout/y"] \
        [get_bd_pins "${name}/mux0_and0/a"] \
        [get_bd_pins "${name}/mux1_and0/a"] \
        [get_bd_pins "${name}/mux2_and0/a"] \
        [get_bd_pins "${name}/mux3_and0/a"]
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

    # Segment 0 (a): m3 + m1 + m2*m0 + ~m2*~m0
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

    # Segment 1 (b): ~m2 + ~m1*~m0 + m1*m0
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

    # Segment 2 (c): m2 + ~m1 + m0
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 "${name}/or3_1"

    connect_bd_net [get_bd_pins "${name}/m2"]       [get_bd_pins "${name}/or3_1/a"]
    connect_bd_net [get_bd_pins "${name}/inv_m1/y"] [get_bd_pins "${name}/or3_1/b"]
    connect_bd_net [get_bd_pins "${name}/m0"]       [get_bd_pins "${name}/or3_1/c"]
    connect_bd_net [get_bd_pins "${name}/or3_1/y"]  [get_bd_pins "${name}/seg2"]

    # Segment 3 (d): m3 + ~m2*~m0 + ~m2*m1 + m1*~m0 + m2*~m1*m0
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

    # Segment 4 (e): ~m2*~m0 + m1*~m0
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

    # Segment 5 (f): m3 + ~m1*~m0 + m2*~m1 + m2*~m0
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

    # Segment 6 (g): m3 + ~m2*m1 + m2*~m1 + m1*~m0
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
for {set i 0} {$i < 16} {incr i} {
    create_bd_port -dir I "sw${i}"
}
for {set i 0} {$i < 7} {incr i} {
    create_bd_port -dir O "d1_${i}"
    create_bd_port -dir O "d0_${i}"
}
create_bd_port -dir O seg_d1
create_bd_port -dir O seg_d0
create_bd_port -dir O led_hundred

# ------------------------------------------------------------------------------
# 2. Instantiate Hierarchical Blocks
# ------------------------------------------------------------------------------
build_const_gen        "const_gen"
build_bcd_adder_1digit "bcd_adder_ones"
build_bcd_adder_1digit "bcd_adder_tens"
build_seg7_decoder     "seg7_dec_ones"
build_seg7_decoder     "seg7_dec_tens"

# ------------------------------------------------------------------------------
# 3. Top-Level Interconnections
# ------------------------------------------------------------------------------
# Constant generator reference + distribution
connect_bd_net [get_bd_ports sw0] [get_bd_pins const_gen/in_ref]
connect_bd_net [get_bd_pins const_gen/const0] \
    [get_bd_pins bcd_adder_ones/cin] \
    [get_bd_pins bcd_adder_ones/const0] \
    [get_bd_pins bcd_adder_tens/const0]
connect_bd_net [get_bd_pins const_gen/const1] \
    [get_bd_pins bcd_adder_ones/const1] \
    [get_bd_pins bcd_adder_tens/const1] \
    [get_bd_ports seg_d1] \
    [get_bd_ports seg_d0]

# Ones-digit BCD Adder: BCD1_0 (sw0..sw3) + BCD2_0 (sw8..sw11)
for {set i 0} {$i < 4} {incr i} {
    set b_idx [expr {$i + 8}]
    connect_bd_net [get_bd_ports "sw${i}"]     [get_bd_pins "bcd_adder_ones/a${i}"]
    connect_bd_net [get_bd_ports "sw${b_idx}"] [get_bd_pins "bcd_adder_ones/b${i}"]
    connect_bd_net [get_bd_pins "bcd_adder_ones/s${i}"] [get_bd_pins "seg7_dec_ones/m${i}"]
}

# Cascade Ones decimal carry -> Tens BCD Adder cin
connect_bd_net [get_bd_pins bcd_adder_ones/cout] [get_bd_pins bcd_adder_tens/cin]

# Tens-digit BCD Adder: BCD1_1 (sw4..sw7) + BCD2_1 (sw12..sw15) + c_ones
for {set i 0} {$i < 4} {incr i} {
    set a_idx [expr {$i + 4}]
    set b_idx [expr {$i + 12}]
    connect_bd_net [get_bd_ports "sw${a_idx}"] [get_bd_pins "bcd_adder_tens/a${i}"]
    connect_bd_net [get_bd_ports "sw${b_idx}"] [get_bd_pins "bcd_adder_tens/b${i}"]
    connect_bd_net [get_bd_pins "bcd_adder_tens/s${i}"] [get_bd_pins "seg7_dec_tens/m${i}"]
}

# Hundreds digit output -> LED (0 or 1)
connect_bd_net [get_bd_pins bcd_adder_tens/cout] [get_bd_ports led_hundred]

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
file copy -force "D:/vivado_program/lab3/part_d.xdc" "${xdc_dir}/part_d.xdc"
if {[llength [get_files -quiet -of_objects [get_filesets constrs_1] "*part_d.xdc"]] == 0} {
    add_files -fileset constrs_1 -norecurse "${xdc_dir}/part_d.xdc"
}
foreach xdc_f [get_files -of_objects [get_filesets constrs_1] *.xdc] {
    if {[string match "*part_d.xdc" $xdc_f]} {
        set_property USED_IN_SYNTHESIS true $xdc_f
        set_property USED_IN_IMPLEMENTATION true $xdc_f
    } else {
        set_property USED_IN_SYNTHESIS false $xdc_f
        set_property USED_IN_IMPLEMENTATION false $xdc_f
    }
}

puts "=================================================================="
puts "Lab 3 Part d (2-Digit BCD Adder, NO Comparator) DONE!"
puts "  Active Top Module : part_d_wrapper"
puts "  Active Constraint : part_d.xdc"
puts "=================================================================="
