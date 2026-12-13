
################################################################
# This is a generated script based on design: part_d
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2019.1
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_msg_id "BD_TCL-109" "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source part_d_script.tcl

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7a35tcsg324-1
   set_property BOARD_PART e-elements.com:ego1:part0:1.0 [current_project]
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name part_d

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_msg_id "BD_TCL-001" "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_msg_id "BD_TCL-002" "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_msg_id "BD_TCL-003" "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_msg_id "BD_TCL-004" "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_msg_id "BD_TCL-005" "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_msg_id "BD_TCL-114" "ERROR" $errMsg}
   return $nRet
}

##################################################################
# DESIGN PROCs
##################################################################


# Hierarchical cell: rca_plus6
proc create_hier_cell_rca_plus6_1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_msg_id "BD_TCL-102" "ERROR" "create_hier_cell_rca_plus6_1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins

  # Create pins
  create_bd_pin -dir I a0
  create_bd_pin -dir I a1
  create_bd_pin -dir I a2
  create_bd_pin -dir I a3
  create_bd_pin -dir I b0
  create_bd_pin -dir I b1
  create_bd_pin -dir I b2
  create_bd_pin -dir I b3
  create_bd_pin -dir I cin
  create_bd_pin -dir O cout
  create_bd_pin -dir O s0
  create_bd_pin -dir O s1
  create_bd_pin -dir O s2
  create_bd_pin -dir O s3

  # Create instance: fa0_and1, and set properties
  set fa0_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa0_and1 ]

  # Create instance: fa0_and2, and set properties
  set fa0_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa0_and2 ]

  # Create instance: fa0_or, and set properties
  set fa0_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa0_or ]

  # Create instance: fa0_xor1, and set properties
  set fa0_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa0_xor1 ]

  # Create instance: fa0_xor2, and set properties
  set fa0_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa0_xor2 ]

  # Create instance: fa1_and1, and set properties
  set fa1_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa1_and1 ]

  # Create instance: fa1_and2, and set properties
  set fa1_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa1_and2 ]

  # Create instance: fa1_or, and set properties
  set fa1_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa1_or ]

  # Create instance: fa1_xor1, and set properties
  set fa1_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa1_xor1 ]

  # Create instance: fa1_xor2, and set properties
  set fa1_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa1_xor2 ]

  # Create instance: fa2_and1, and set properties
  set fa2_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa2_and1 ]

  # Create instance: fa2_and2, and set properties
  set fa2_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa2_and2 ]

  # Create instance: fa2_or, and set properties
  set fa2_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa2_or ]

  # Create instance: fa2_xor1, and set properties
  set fa2_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa2_xor1 ]

  # Create instance: fa2_xor2, and set properties
  set fa2_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa2_xor2 ]

  # Create instance: fa3_and1, and set properties
  set fa3_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa3_and1 ]

  # Create instance: fa3_and2, and set properties
  set fa3_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa3_and2 ]

  # Create instance: fa3_or, and set properties
  set fa3_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa3_or ]

  # Create instance: fa3_xor1, and set properties
  set fa3_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa3_xor1 ]

  # Create instance: fa3_xor2, and set properties
  set fa3_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa3_xor2 ]

  # Create port connections
  connect_bd_net -net a0_1 [get_bd_pins a0] [get_bd_pins fa0_and1/a] [get_bd_pins fa0_xor1/a]
  connect_bd_net -net a1_1 [get_bd_pins a1] [get_bd_pins fa1_and1/a] [get_bd_pins fa1_xor1/a]
  connect_bd_net -net a2_1 [get_bd_pins a2] [get_bd_pins fa2_and1/a] [get_bd_pins fa2_xor1/a]
  connect_bd_net -net a3_1 [get_bd_pins a3] [get_bd_pins fa3_and1/a] [get_bd_pins fa3_xor1/a]
  connect_bd_net -net b0_1 [get_bd_pins b0] [get_bd_pins fa0_and1/b] [get_bd_pins fa0_xor1/b]
  connect_bd_net -net b1_1 [get_bd_pins b1] [get_bd_pins fa1_and1/b] [get_bd_pins fa1_xor1/b]
  connect_bd_net -net b2_1 [get_bd_pins b2] [get_bd_pins fa2_and1/b] [get_bd_pins fa2_xor1/b]
  connect_bd_net -net b3_1 [get_bd_pins b3] [get_bd_pins fa3_and1/b] [get_bd_pins fa3_xor1/b]
  connect_bd_net -net cin_1 [get_bd_pins cin] [get_bd_pins fa0_and2/b] [get_bd_pins fa0_xor2/b]
  connect_bd_net -net fa0_and1_y [get_bd_pins fa0_and1/y] [get_bd_pins fa0_or/a]
  connect_bd_net -net fa0_and2_y [get_bd_pins fa0_and2/y] [get_bd_pins fa0_or/b]
  connect_bd_net -net fa0_or_y [get_bd_pins fa0_or/y] [get_bd_pins fa1_and2/b] [get_bd_pins fa1_xor2/b]
  connect_bd_net -net fa0_xor1_y [get_bd_pins fa0_and2/a] [get_bd_pins fa0_xor1/y] [get_bd_pins fa0_xor2/a]
  connect_bd_net -net fa0_xor2_y [get_bd_pins s0] [get_bd_pins fa0_xor2/y]
  connect_bd_net -net fa1_and1_y [get_bd_pins fa1_and1/y] [get_bd_pins fa1_or/a]
  connect_bd_net -net fa1_and2_y [get_bd_pins fa1_and2/y] [get_bd_pins fa1_or/b]
  connect_bd_net -net fa1_or_y [get_bd_pins fa1_or/y] [get_bd_pins fa2_and2/b] [get_bd_pins fa2_xor2/b]
  connect_bd_net -net fa1_xor1_y [get_bd_pins fa1_and2/a] [get_bd_pins fa1_xor1/y] [get_bd_pins fa1_xor2/a]
  connect_bd_net -net fa1_xor2_y [get_bd_pins s1] [get_bd_pins fa1_xor2/y]
  connect_bd_net -net fa2_and1_y [get_bd_pins fa2_and1/y] [get_bd_pins fa2_or/a]
  connect_bd_net -net fa2_and2_y [get_bd_pins fa2_and2/y] [get_bd_pins fa2_or/b]
  connect_bd_net -net fa2_or_y [get_bd_pins fa2_or/y] [get_bd_pins fa3_and2/b] [get_bd_pins fa3_xor2/b]
  connect_bd_net -net fa2_xor1_y [get_bd_pins fa2_and2/a] [get_bd_pins fa2_xor1/y] [get_bd_pins fa2_xor2/a]
  connect_bd_net -net fa2_xor2_y [get_bd_pins s2] [get_bd_pins fa2_xor2/y]
  connect_bd_net -net fa3_and1_y [get_bd_pins fa3_and1/y] [get_bd_pins fa3_or/a]
  connect_bd_net -net fa3_and2_y [get_bd_pins fa3_and2/y] [get_bd_pins fa3_or/b]
  connect_bd_net -net fa3_or_y [get_bd_pins cout] [get_bd_pins fa3_or/y]
  connect_bd_net -net fa3_xor1_y [get_bd_pins fa3_and2/a] [get_bd_pins fa3_xor1/y] [get_bd_pins fa3_xor2/a]
  connect_bd_net -net fa3_xor2_y [get_bd_pins s3] [get_bd_pins fa3_xor2/y]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: rca_add
proc create_hier_cell_rca_add_1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_msg_id "BD_TCL-102" "ERROR" "create_hier_cell_rca_add_1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins

  # Create pins
  create_bd_pin -dir I a0
  create_bd_pin -dir I a1
  create_bd_pin -dir I a2
  create_bd_pin -dir I a3
  create_bd_pin -dir I b0
  create_bd_pin -dir I b1
  create_bd_pin -dir I b2
  create_bd_pin -dir I b3
  create_bd_pin -dir I cin
  create_bd_pin -dir O cout
  create_bd_pin -dir O s0
  create_bd_pin -dir O s1
  create_bd_pin -dir O s2
  create_bd_pin -dir O s3

  # Create instance: fa0_and1, and set properties
  set fa0_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa0_and1 ]

  # Create instance: fa0_and2, and set properties
  set fa0_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa0_and2 ]

  # Create instance: fa0_or, and set properties
  set fa0_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa0_or ]

  # Create instance: fa0_xor1, and set properties
  set fa0_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa0_xor1 ]

  # Create instance: fa0_xor2, and set properties
  set fa0_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa0_xor2 ]

  # Create instance: fa1_and1, and set properties
  set fa1_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa1_and1 ]

  # Create instance: fa1_and2, and set properties
  set fa1_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa1_and2 ]

  # Create instance: fa1_or, and set properties
  set fa1_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa1_or ]

  # Create instance: fa1_xor1, and set properties
  set fa1_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa1_xor1 ]

  # Create instance: fa1_xor2, and set properties
  set fa1_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa1_xor2 ]

  # Create instance: fa2_and1, and set properties
  set fa2_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa2_and1 ]

  # Create instance: fa2_and2, and set properties
  set fa2_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa2_and2 ]

  # Create instance: fa2_or, and set properties
  set fa2_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa2_or ]

  # Create instance: fa2_xor1, and set properties
  set fa2_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa2_xor1 ]

  # Create instance: fa2_xor2, and set properties
  set fa2_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa2_xor2 ]

  # Create instance: fa3_and1, and set properties
  set fa3_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa3_and1 ]

  # Create instance: fa3_and2, and set properties
  set fa3_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa3_and2 ]

  # Create instance: fa3_or, and set properties
  set fa3_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa3_or ]

  # Create instance: fa3_xor1, and set properties
  set fa3_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa3_xor1 ]

  # Create instance: fa3_xor2, and set properties
  set fa3_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa3_xor2 ]

  # Create port connections
  connect_bd_net -net a0_1 [get_bd_pins a0] [get_bd_pins fa0_and1/a] [get_bd_pins fa0_xor1/a]
  connect_bd_net -net a1_1 [get_bd_pins a1] [get_bd_pins fa1_and1/a] [get_bd_pins fa1_xor1/a]
  connect_bd_net -net a2_1 [get_bd_pins a2] [get_bd_pins fa2_and1/a] [get_bd_pins fa2_xor1/a]
  connect_bd_net -net a3_1 [get_bd_pins a3] [get_bd_pins fa3_and1/a] [get_bd_pins fa3_xor1/a]
  connect_bd_net -net b0_1 [get_bd_pins b0] [get_bd_pins fa0_and1/b] [get_bd_pins fa0_xor1/b]
  connect_bd_net -net b1_1 [get_bd_pins b1] [get_bd_pins fa1_and1/b] [get_bd_pins fa1_xor1/b]
  connect_bd_net -net b2_1 [get_bd_pins b2] [get_bd_pins fa2_and1/b] [get_bd_pins fa2_xor1/b]
  connect_bd_net -net b3_1 [get_bd_pins b3] [get_bd_pins fa3_and1/b] [get_bd_pins fa3_xor1/b]
  connect_bd_net -net cin_1 [get_bd_pins cin] [get_bd_pins fa0_and2/b] [get_bd_pins fa0_xor2/b]
  connect_bd_net -net fa0_and1_y [get_bd_pins fa0_and1/y] [get_bd_pins fa0_or/a]
  connect_bd_net -net fa0_and2_y [get_bd_pins fa0_and2/y] [get_bd_pins fa0_or/b]
  connect_bd_net -net fa0_or_y [get_bd_pins fa0_or/y] [get_bd_pins fa1_and2/b] [get_bd_pins fa1_xor2/b]
  connect_bd_net -net fa0_xor1_y [get_bd_pins fa0_and2/a] [get_bd_pins fa0_xor1/y] [get_bd_pins fa0_xor2/a]
  connect_bd_net -net fa0_xor2_y [get_bd_pins s0] [get_bd_pins fa0_xor2/y]
  connect_bd_net -net fa1_and1_y [get_bd_pins fa1_and1/y] [get_bd_pins fa1_or/a]
  connect_bd_net -net fa1_and2_y [get_bd_pins fa1_and2/y] [get_bd_pins fa1_or/b]
  connect_bd_net -net fa1_or_y [get_bd_pins fa1_or/y] [get_bd_pins fa2_and2/b] [get_bd_pins fa2_xor2/b]
  connect_bd_net -net fa1_xor1_y [get_bd_pins fa1_and2/a] [get_bd_pins fa1_xor1/y] [get_bd_pins fa1_xor2/a]
  connect_bd_net -net fa1_xor2_y [get_bd_pins s1] [get_bd_pins fa1_xor2/y]
  connect_bd_net -net fa2_and1_y [get_bd_pins fa2_and1/y] [get_bd_pins fa2_or/a]
  connect_bd_net -net fa2_and2_y [get_bd_pins fa2_and2/y] [get_bd_pins fa2_or/b]
  connect_bd_net -net fa2_or_y [get_bd_pins fa2_or/y] [get_bd_pins fa3_and2/b] [get_bd_pins fa3_xor2/b]
  connect_bd_net -net fa2_xor1_y [get_bd_pins fa2_and2/a] [get_bd_pins fa2_xor1/y] [get_bd_pins fa2_xor2/a]
  connect_bd_net -net fa2_xor2_y [get_bd_pins s2] [get_bd_pins fa2_xor2/y]
  connect_bd_net -net fa3_and1_y [get_bd_pins fa3_and1/y] [get_bd_pins fa3_or/a]
  connect_bd_net -net fa3_and2_y [get_bd_pins fa3_and2/y] [get_bd_pins fa3_or/b]
  connect_bd_net -net fa3_or_y [get_bd_pins cout] [get_bd_pins fa3_or/y]
  connect_bd_net -net fa3_xor1_y [get_bd_pins fa3_and2/a] [get_bd_pins fa3_xor1/y] [get_bd_pins fa3_xor2/a]
  connect_bd_net -net fa3_xor2_y [get_bd_pins s3] [get_bd_pins fa3_xor2/y]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: rca_plus6
proc create_hier_cell_rca_plus6 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_msg_id "BD_TCL-102" "ERROR" "create_hier_cell_rca_plus6() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins

  # Create pins
  create_bd_pin -dir I a0
  create_bd_pin -dir I a1
  create_bd_pin -dir I a2
  create_bd_pin -dir I a3
  create_bd_pin -dir I b0
  create_bd_pin -dir I b1
  create_bd_pin -dir I b2
  create_bd_pin -dir I b3
  create_bd_pin -dir I cin
  create_bd_pin -dir O cout
  create_bd_pin -dir O s0
  create_bd_pin -dir O s1
  create_bd_pin -dir O s2
  create_bd_pin -dir O s3

  # Create instance: fa0_and1, and set properties
  set fa0_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa0_and1 ]

  # Create instance: fa0_and2, and set properties
  set fa0_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa0_and2 ]

  # Create instance: fa0_or, and set properties
  set fa0_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa0_or ]

  # Create instance: fa0_xor1, and set properties
  set fa0_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa0_xor1 ]

  # Create instance: fa0_xor2, and set properties
  set fa0_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa0_xor2 ]

  # Create instance: fa1_and1, and set properties
  set fa1_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa1_and1 ]

  # Create instance: fa1_and2, and set properties
  set fa1_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa1_and2 ]

  # Create instance: fa1_or, and set properties
  set fa1_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa1_or ]

  # Create instance: fa1_xor1, and set properties
  set fa1_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa1_xor1 ]

  # Create instance: fa1_xor2, and set properties
  set fa1_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa1_xor2 ]

  # Create instance: fa2_and1, and set properties
  set fa2_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa2_and1 ]

  # Create instance: fa2_and2, and set properties
  set fa2_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa2_and2 ]

  # Create instance: fa2_or, and set properties
  set fa2_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa2_or ]

  # Create instance: fa2_xor1, and set properties
  set fa2_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa2_xor1 ]

  # Create instance: fa2_xor2, and set properties
  set fa2_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa2_xor2 ]

  # Create instance: fa3_and1, and set properties
  set fa3_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa3_and1 ]

  # Create instance: fa3_and2, and set properties
  set fa3_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa3_and2 ]

  # Create instance: fa3_or, and set properties
  set fa3_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa3_or ]

  # Create instance: fa3_xor1, and set properties
  set fa3_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa3_xor1 ]

  # Create instance: fa3_xor2, and set properties
  set fa3_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa3_xor2 ]

  # Create port connections
  connect_bd_net -net a0_1 [get_bd_pins a0] [get_bd_pins fa0_and1/a] [get_bd_pins fa0_xor1/a]
  connect_bd_net -net a1_1 [get_bd_pins a1] [get_bd_pins fa1_and1/a] [get_bd_pins fa1_xor1/a]
  connect_bd_net -net a2_1 [get_bd_pins a2] [get_bd_pins fa2_and1/a] [get_bd_pins fa2_xor1/a]
  connect_bd_net -net a3_1 [get_bd_pins a3] [get_bd_pins fa3_and1/a] [get_bd_pins fa3_xor1/a]
  connect_bd_net -net b0_1 [get_bd_pins b0] [get_bd_pins fa0_and1/b] [get_bd_pins fa0_xor1/b]
  connect_bd_net -net b1_1 [get_bd_pins b1] [get_bd_pins fa1_and1/b] [get_bd_pins fa1_xor1/b]
  connect_bd_net -net b2_1 [get_bd_pins b2] [get_bd_pins fa2_and1/b] [get_bd_pins fa2_xor1/b]
  connect_bd_net -net b3_1 [get_bd_pins b3] [get_bd_pins fa3_and1/b] [get_bd_pins fa3_xor1/b]
  connect_bd_net -net cin_1 [get_bd_pins cin] [get_bd_pins fa0_and2/b] [get_bd_pins fa0_xor2/b]
  connect_bd_net -net fa0_and1_y [get_bd_pins fa0_and1/y] [get_bd_pins fa0_or/a]
  connect_bd_net -net fa0_and2_y [get_bd_pins fa0_and2/y] [get_bd_pins fa0_or/b]
  connect_bd_net -net fa0_or_y [get_bd_pins fa0_or/y] [get_bd_pins fa1_and2/b] [get_bd_pins fa1_xor2/b]
  connect_bd_net -net fa0_xor1_y [get_bd_pins fa0_and2/a] [get_bd_pins fa0_xor1/y] [get_bd_pins fa0_xor2/a]
  connect_bd_net -net fa0_xor2_y [get_bd_pins s0] [get_bd_pins fa0_xor2/y]
  connect_bd_net -net fa1_and1_y [get_bd_pins fa1_and1/y] [get_bd_pins fa1_or/a]
  connect_bd_net -net fa1_and2_y [get_bd_pins fa1_and2/y] [get_bd_pins fa1_or/b]
  connect_bd_net -net fa1_or_y [get_bd_pins fa1_or/y] [get_bd_pins fa2_and2/b] [get_bd_pins fa2_xor2/b]
  connect_bd_net -net fa1_xor1_y [get_bd_pins fa1_and2/a] [get_bd_pins fa1_xor1/y] [get_bd_pins fa1_xor2/a]
  connect_bd_net -net fa1_xor2_y [get_bd_pins s1] [get_bd_pins fa1_xor2/y]
  connect_bd_net -net fa2_and1_y [get_bd_pins fa2_and1/y] [get_bd_pins fa2_or/a]
  connect_bd_net -net fa2_and2_y [get_bd_pins fa2_and2/y] [get_bd_pins fa2_or/b]
  connect_bd_net -net fa2_or_y [get_bd_pins fa2_or/y] [get_bd_pins fa3_and2/b] [get_bd_pins fa3_xor2/b]
  connect_bd_net -net fa2_xor1_y [get_bd_pins fa2_and2/a] [get_bd_pins fa2_xor1/y] [get_bd_pins fa2_xor2/a]
  connect_bd_net -net fa2_xor2_y [get_bd_pins s2] [get_bd_pins fa2_xor2/y]
  connect_bd_net -net fa3_and1_y [get_bd_pins fa3_and1/y] [get_bd_pins fa3_or/a]
  connect_bd_net -net fa3_and2_y [get_bd_pins fa3_and2/y] [get_bd_pins fa3_or/b]
  connect_bd_net -net fa3_or_y [get_bd_pins cout] [get_bd_pins fa3_or/y]
  connect_bd_net -net fa3_xor1_y [get_bd_pins fa3_and2/a] [get_bd_pins fa3_xor1/y] [get_bd_pins fa3_xor2/a]
  connect_bd_net -net fa3_xor2_y [get_bd_pins s3] [get_bd_pins fa3_xor2/y]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: rca_add
proc create_hier_cell_rca_add { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_msg_id "BD_TCL-102" "ERROR" "create_hier_cell_rca_add() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins

  # Create pins
  create_bd_pin -dir I a0
  create_bd_pin -dir I a1
  create_bd_pin -dir I a2
  create_bd_pin -dir I a3
  create_bd_pin -dir I b0
  create_bd_pin -dir I b1
  create_bd_pin -dir I b2
  create_bd_pin -dir I b3
  create_bd_pin -dir I cin
  create_bd_pin -dir O cout
  create_bd_pin -dir O s0
  create_bd_pin -dir O s1
  create_bd_pin -dir O s2
  create_bd_pin -dir O s3

  # Create instance: fa0_and1, and set properties
  set fa0_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa0_and1 ]

  # Create instance: fa0_and2, and set properties
  set fa0_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa0_and2 ]

  # Create instance: fa0_or, and set properties
  set fa0_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa0_or ]

  # Create instance: fa0_xor1, and set properties
  set fa0_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa0_xor1 ]

  # Create instance: fa0_xor2, and set properties
  set fa0_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa0_xor2 ]

  # Create instance: fa1_and1, and set properties
  set fa1_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa1_and1 ]

  # Create instance: fa1_and2, and set properties
  set fa1_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa1_and2 ]

  # Create instance: fa1_or, and set properties
  set fa1_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa1_or ]

  # Create instance: fa1_xor1, and set properties
  set fa1_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa1_xor1 ]

  # Create instance: fa1_xor2, and set properties
  set fa1_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa1_xor2 ]

  # Create instance: fa2_and1, and set properties
  set fa2_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa2_and1 ]

  # Create instance: fa2_and2, and set properties
  set fa2_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa2_and2 ]

  # Create instance: fa2_or, and set properties
  set fa2_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa2_or ]

  # Create instance: fa2_xor1, and set properties
  set fa2_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa2_xor1 ]

  # Create instance: fa2_xor2, and set properties
  set fa2_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa2_xor2 ]

  # Create instance: fa3_and1, and set properties
  set fa3_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa3_and1 ]

  # Create instance: fa3_and2, and set properties
  set fa3_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa3_and2 ]

  # Create instance: fa3_or, and set properties
  set fa3_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa3_or ]

  # Create instance: fa3_xor1, and set properties
  set fa3_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa3_xor1 ]

  # Create instance: fa3_xor2, and set properties
  set fa3_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa3_xor2 ]

  # Create port connections
  connect_bd_net -net a0_1 [get_bd_pins a0] [get_bd_pins fa0_and1/a] [get_bd_pins fa0_xor1/a]
  connect_bd_net -net a1_1 [get_bd_pins a1] [get_bd_pins fa1_and1/a] [get_bd_pins fa1_xor1/a]
  connect_bd_net -net a2_1 [get_bd_pins a2] [get_bd_pins fa2_and1/a] [get_bd_pins fa2_xor1/a]
  connect_bd_net -net a3_1 [get_bd_pins a3] [get_bd_pins fa3_and1/a] [get_bd_pins fa3_xor1/a]
  connect_bd_net -net b0_1 [get_bd_pins b0] [get_bd_pins fa0_and1/b] [get_bd_pins fa0_xor1/b]
  connect_bd_net -net b1_1 [get_bd_pins b1] [get_bd_pins fa1_and1/b] [get_bd_pins fa1_xor1/b]
  connect_bd_net -net b2_1 [get_bd_pins b2] [get_bd_pins fa2_and1/b] [get_bd_pins fa2_xor1/b]
  connect_bd_net -net b3_1 [get_bd_pins b3] [get_bd_pins fa3_and1/b] [get_bd_pins fa3_xor1/b]
  connect_bd_net -net cin_1 [get_bd_pins cin] [get_bd_pins fa0_and2/b] [get_bd_pins fa0_xor2/b]
  connect_bd_net -net fa0_and1_y [get_bd_pins fa0_and1/y] [get_bd_pins fa0_or/a]
  connect_bd_net -net fa0_and2_y [get_bd_pins fa0_and2/y] [get_bd_pins fa0_or/b]
  connect_bd_net -net fa0_or_y [get_bd_pins fa0_or/y] [get_bd_pins fa1_and2/b] [get_bd_pins fa1_xor2/b]
  connect_bd_net -net fa0_xor1_y [get_bd_pins fa0_and2/a] [get_bd_pins fa0_xor1/y] [get_bd_pins fa0_xor2/a]
  connect_bd_net -net fa0_xor2_y [get_bd_pins s0] [get_bd_pins fa0_xor2/y]
  connect_bd_net -net fa1_and1_y [get_bd_pins fa1_and1/y] [get_bd_pins fa1_or/a]
  connect_bd_net -net fa1_and2_y [get_bd_pins fa1_and2/y] [get_bd_pins fa1_or/b]
  connect_bd_net -net fa1_or_y [get_bd_pins fa1_or/y] [get_bd_pins fa2_and2/b] [get_bd_pins fa2_xor2/b]
  connect_bd_net -net fa1_xor1_y [get_bd_pins fa1_and2/a] [get_bd_pins fa1_xor1/y] [get_bd_pins fa1_xor2/a]
  connect_bd_net -net fa1_xor2_y [get_bd_pins s1] [get_bd_pins fa1_xor2/y]
  connect_bd_net -net fa2_and1_y [get_bd_pins fa2_and1/y] [get_bd_pins fa2_or/a]
  connect_bd_net -net fa2_and2_y [get_bd_pins fa2_and2/y] [get_bd_pins fa2_or/b]
  connect_bd_net -net fa2_or_y [get_bd_pins fa2_or/y] [get_bd_pins fa3_and2/b] [get_bd_pins fa3_xor2/b]
  connect_bd_net -net fa2_xor1_y [get_bd_pins fa2_and2/a] [get_bd_pins fa2_xor1/y] [get_bd_pins fa2_xor2/a]
  connect_bd_net -net fa2_xor2_y [get_bd_pins s2] [get_bd_pins fa2_xor2/y]
  connect_bd_net -net fa3_and1_y [get_bd_pins fa3_and1/y] [get_bd_pins fa3_or/a]
  connect_bd_net -net fa3_and2_y [get_bd_pins fa3_and2/y] [get_bd_pins fa3_or/b]
  connect_bd_net -net fa3_or_y [get_bd_pins cout] [get_bd_pins fa3_or/y]
  connect_bd_net -net fa3_xor1_y [get_bd_pins fa3_and2/a] [get_bd_pins fa3_xor1/y] [get_bd_pins fa3_xor2/a]
  connect_bd_net -net fa3_xor2_y [get_bd_pins s3] [get_bd_pins fa3_xor2/y]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: seg7_dec_tens
proc create_hier_cell_seg7_dec_tens { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_msg_id "BD_TCL-102" "ERROR" "create_hier_cell_seg7_dec_tens() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins

  # Create pins
  create_bd_pin -dir I m0
  create_bd_pin -dir I m1
  create_bd_pin -dir I m2
  create_bd_pin -dir I m3
  create_bd_pin -dir O seg0
  create_bd_pin -dir O seg1
  create_bd_pin -dir O seg2
  create_bd_pin -dir O seg3
  create_bd_pin -dir O seg4
  create_bd_pin -dir O seg5
  create_bd_pin -dir O seg6

  # Create instance: and2_0, and set properties
  set and2_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_0 ]

  # Create instance: and2_1, and set properties
  set and2_1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_1 ]

  # Create instance: and2_2, and set properties
  set and2_2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_2 ]

  # Create instance: and2_3, and set properties
  set and2_3 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_3 ]

  # Create instance: and2_4, and set properties
  set and2_4 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_4 ]

  # Create instance: and2_5, and set properties
  set and2_5 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_5 ]

  # Create instance: and2_6, and set properties
  set and2_6 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_6 ]

  # Create instance: and2_7, and set properties
  set and2_7 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_7 ]

  # Create instance: and2_8, and set properties
  set and2_8 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_8 ]

  # Create instance: and2_9, and set properties
  set and2_9 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_9 ]

  # Create instance: and2_10, and set properties
  set and2_10 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_10 ]

  # Create instance: and2_11, and set properties
  set and2_11 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_11 ]

  # Create instance: and2_12, and set properties
  set and2_12 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_12 ]

  # Create instance: and2_13, and set properties
  set and2_13 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_13 ]

  # Create instance: and2_14, and set properties
  set and2_14 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_14 ]

  # Create instance: and3_0, and set properties
  set and3_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 and3_0 ]

  # Create instance: inv_m0, and set properties
  set inv_m0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m0 ]

  # Create instance: inv_m1, and set properties
  set inv_m1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m1 ]

  # Create instance: inv_m2, and set properties
  set inv_m2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m2 ]

  # Create instance: or2_0, and set properties
  set or2_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 or2_0 ]

  # Create instance: or3_0, and set properties
  set or3_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 or3_0 ]

  # Create instance: or3_1, and set properties
  set or3_1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 or3_1 ]

  # Create instance: or4_0, and set properties
  set or4_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0 or4_0 ]

  # Create instance: or4_1, and set properties
  set or4_1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0 or4_1 ]

  # Create instance: or4_2, and set properties
  set or4_2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0 or4_2 ]

  # Create instance: or5_0, and set properties
  set or5_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or5:1.0 or5_0 ]

  # Create port connections
  connect_bd_net -net and2_0_y [get_bd_pins and2_0/y] [get_bd_pins or4_0/c]
  connect_bd_net -net and2_10_y [get_bd_pins and2_10/y] [get_bd_pins or4_1/c]
  connect_bd_net -net and2_11_y [get_bd_pins and2_11/y] [get_bd_pins or4_1/d]
  connect_bd_net -net and2_12_y [get_bd_pins and2_12/y] [get_bd_pins or4_2/b]
  connect_bd_net -net and2_13_y [get_bd_pins and2_13/y] [get_bd_pins or4_2/c]
  connect_bd_net -net and2_14_y [get_bd_pins and2_14/y] [get_bd_pins or4_2/d]
  connect_bd_net -net and2_1_y [get_bd_pins and2_1/y] [get_bd_pins or4_0/d]
  connect_bd_net -net and2_2_y [get_bd_pins and2_2/y] [get_bd_pins or3_0/b]
  connect_bd_net -net and2_3_y [get_bd_pins and2_3/y] [get_bd_pins or3_0/c]
  connect_bd_net -net and2_4_y [get_bd_pins and2_4/y] [get_bd_pins or5_0/b]
  connect_bd_net -net and2_5_y [get_bd_pins and2_5/y] [get_bd_pins or5_0/c]
  connect_bd_net -net and2_6_y [get_bd_pins and2_6/y] [get_bd_pins or5_0/d]
  connect_bd_net -net and2_7_y [get_bd_pins and2_7/y] [get_bd_pins or2_0/a]
  connect_bd_net -net and2_8_y [get_bd_pins and2_8/y] [get_bd_pins or2_0/b]
  connect_bd_net -net and2_9_y [get_bd_pins and2_9/y] [get_bd_pins or4_1/b]
  connect_bd_net -net and3_0_y [get_bd_pins and3_0/y] [get_bd_pins or5_0/e]
  connect_bd_net -net inv_m0_y [get_bd_pins and2_1/b] [get_bd_pins and2_11/b] [get_bd_pins and2_14/b] [get_bd_pins and2_2/b] [get_bd_pins and2_4/b] [get_bd_pins and2_6/b] [get_bd_pins and2_7/b] [get_bd_pins and2_8/b] [get_bd_pins and2_9/b] [get_bd_pins inv_m0/y]
  connect_bd_net -net inv_m1_y [get_bd_pins and2_10/b] [get_bd_pins and2_13/b] [get_bd_pins and2_2/a] [get_bd_pins and2_9/a] [get_bd_pins and3_0/b] [get_bd_pins inv_m1/y] [get_bd_pins or3_1/b]
  connect_bd_net -net inv_m2_y [get_bd_pins and2_1/a] [get_bd_pins and2_12/a] [get_bd_pins and2_4/a] [get_bd_pins and2_5/a] [get_bd_pins and2_7/a] [get_bd_pins inv_m2/y] [get_bd_pins or3_0/a]
  connect_bd_net -net m0_1 [get_bd_pins m0] [get_bd_pins and2_0/b] [get_bd_pins and2_3/b] [get_bd_pins and3_0/c] [get_bd_pins inv_m0/a] [get_bd_pins or3_1/c]
  connect_bd_net -net m1_1 [get_bd_pins m1] [get_bd_pins and2_12/b] [get_bd_pins and2_14/a] [get_bd_pins and2_3/a] [get_bd_pins and2_5/b] [get_bd_pins and2_6/a] [get_bd_pins and2_8/a] [get_bd_pins inv_m1/a] [get_bd_pins or4_0/b]
  connect_bd_net -net m2_1 [get_bd_pins m2] [get_bd_pins and2_0/a] [get_bd_pins and2_10/a] [get_bd_pins and2_11/a] [get_bd_pins and2_13/a] [get_bd_pins and3_0/a] [get_bd_pins inv_m2/a] [get_bd_pins or3_1/a]
  connect_bd_net -net m3_1 [get_bd_pins m3] [get_bd_pins or4_0/a] [get_bd_pins or4_1/a] [get_bd_pins or4_2/a] [get_bd_pins or5_0/a]
  connect_bd_net -net or2_0_y [get_bd_pins seg4] [get_bd_pins or2_0/y]
  connect_bd_net -net or3_0_y [get_bd_pins seg1] [get_bd_pins or3_0/y]
  connect_bd_net -net or3_1_y [get_bd_pins seg2] [get_bd_pins or3_1/y]
  connect_bd_net -net or4_0_y [get_bd_pins seg0] [get_bd_pins or4_0/y]
  connect_bd_net -net or4_1_y [get_bd_pins seg5] [get_bd_pins or4_1/y]
  connect_bd_net -net or4_2_y [get_bd_pins seg6] [get_bd_pins or4_2/y]
  connect_bd_net -net or5_0_y [get_bd_pins seg3] [get_bd_pins or5_0/y]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: seg7_dec_ones
proc create_hier_cell_seg7_dec_ones { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_msg_id "BD_TCL-102" "ERROR" "create_hier_cell_seg7_dec_ones() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins

  # Create pins
  create_bd_pin -dir I m0
  create_bd_pin -dir I m1
  create_bd_pin -dir I m2
  create_bd_pin -dir I m3
  create_bd_pin -dir O seg0
  create_bd_pin -dir O seg1
  create_bd_pin -dir O seg2
  create_bd_pin -dir O seg3
  create_bd_pin -dir O seg4
  create_bd_pin -dir O seg5
  create_bd_pin -dir O seg6

  # Create instance: and2_0, and set properties
  set and2_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_0 ]

  # Create instance: and2_1, and set properties
  set and2_1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_1 ]

  # Create instance: and2_2, and set properties
  set and2_2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_2 ]

  # Create instance: and2_3, and set properties
  set and2_3 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_3 ]

  # Create instance: and2_4, and set properties
  set and2_4 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_4 ]

  # Create instance: and2_5, and set properties
  set and2_5 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_5 ]

  # Create instance: and2_6, and set properties
  set and2_6 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_6 ]

  # Create instance: and2_7, and set properties
  set and2_7 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_7 ]

  # Create instance: and2_8, and set properties
  set and2_8 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_8 ]

  # Create instance: and2_9, and set properties
  set and2_9 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_9 ]

  # Create instance: and2_10, and set properties
  set and2_10 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_10 ]

  # Create instance: and2_11, and set properties
  set and2_11 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_11 ]

  # Create instance: and2_12, and set properties
  set and2_12 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_12 ]

  # Create instance: and2_13, and set properties
  set and2_13 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_13 ]

  # Create instance: and2_14, and set properties
  set and2_14 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_14 ]

  # Create instance: and3_0, and set properties
  set and3_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 and3_0 ]

  # Create instance: inv_m0, and set properties
  set inv_m0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m0 ]

  # Create instance: inv_m1, and set properties
  set inv_m1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m1 ]

  # Create instance: inv_m2, and set properties
  set inv_m2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m2 ]

  # Create instance: or2_0, and set properties
  set or2_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 or2_0 ]

  # Create instance: or3_0, and set properties
  set or3_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 or3_0 ]

  # Create instance: or3_1, and set properties
  set or3_1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 or3_1 ]

  # Create instance: or4_0, and set properties
  set or4_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0 or4_0 ]

  # Create instance: or4_1, and set properties
  set or4_1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0 or4_1 ]

  # Create instance: or4_2, and set properties
  set or4_2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0 or4_2 ]

  # Create instance: or5_0, and set properties
  set or5_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or5:1.0 or5_0 ]

  # Create port connections
  connect_bd_net -net and2_0_y [get_bd_pins and2_0/y] [get_bd_pins or4_0/c]
  connect_bd_net -net and2_10_y [get_bd_pins and2_10/y] [get_bd_pins or4_1/c]
  connect_bd_net -net and2_11_y [get_bd_pins and2_11/y] [get_bd_pins or4_1/d]
  connect_bd_net -net and2_12_y [get_bd_pins and2_12/y] [get_bd_pins or4_2/b]
  connect_bd_net -net and2_13_y [get_bd_pins and2_13/y] [get_bd_pins or4_2/c]
  connect_bd_net -net and2_14_y [get_bd_pins and2_14/y] [get_bd_pins or4_2/d]
  connect_bd_net -net and2_1_y [get_bd_pins and2_1/y] [get_bd_pins or4_0/d]
  connect_bd_net -net and2_2_y [get_bd_pins and2_2/y] [get_bd_pins or3_0/b]
  connect_bd_net -net and2_3_y [get_bd_pins and2_3/y] [get_bd_pins or3_0/c]
  connect_bd_net -net and2_4_y [get_bd_pins and2_4/y] [get_bd_pins or5_0/b]
  connect_bd_net -net and2_5_y [get_bd_pins and2_5/y] [get_bd_pins or5_0/c]
  connect_bd_net -net and2_6_y [get_bd_pins and2_6/y] [get_bd_pins or5_0/d]
  connect_bd_net -net and2_7_y [get_bd_pins and2_7/y] [get_bd_pins or2_0/a]
  connect_bd_net -net and2_8_y [get_bd_pins and2_8/y] [get_bd_pins or2_0/b]
  connect_bd_net -net and2_9_y [get_bd_pins and2_9/y] [get_bd_pins or4_1/b]
  connect_bd_net -net and3_0_y [get_bd_pins and3_0/y] [get_bd_pins or5_0/e]
  connect_bd_net -net inv_m0_y [get_bd_pins and2_1/b] [get_bd_pins and2_11/b] [get_bd_pins and2_14/b] [get_bd_pins and2_2/b] [get_bd_pins and2_4/b] [get_bd_pins and2_6/b] [get_bd_pins and2_7/b] [get_bd_pins and2_8/b] [get_bd_pins and2_9/b] [get_bd_pins inv_m0/y]
  connect_bd_net -net inv_m1_y [get_bd_pins and2_10/b] [get_bd_pins and2_13/b] [get_bd_pins and2_2/a] [get_bd_pins and2_9/a] [get_bd_pins and3_0/b] [get_bd_pins inv_m1/y] [get_bd_pins or3_1/b]
  connect_bd_net -net inv_m2_y [get_bd_pins and2_1/a] [get_bd_pins and2_12/a] [get_bd_pins and2_4/a] [get_bd_pins and2_5/a] [get_bd_pins and2_7/a] [get_bd_pins inv_m2/y] [get_bd_pins or3_0/a]
  connect_bd_net -net m0_1 [get_bd_pins m0] [get_bd_pins and2_0/b] [get_bd_pins and2_3/b] [get_bd_pins and3_0/c] [get_bd_pins inv_m0/a] [get_bd_pins or3_1/c]
  connect_bd_net -net m1_1 [get_bd_pins m1] [get_bd_pins and2_12/b] [get_bd_pins and2_14/a] [get_bd_pins and2_3/a] [get_bd_pins and2_5/b] [get_bd_pins and2_6/a] [get_bd_pins and2_8/a] [get_bd_pins inv_m1/a] [get_bd_pins or4_0/b]
  connect_bd_net -net m2_1 [get_bd_pins m2] [get_bd_pins and2_0/a] [get_bd_pins and2_10/a] [get_bd_pins and2_11/a] [get_bd_pins and2_13/a] [get_bd_pins and3_0/a] [get_bd_pins inv_m2/a] [get_bd_pins or3_1/a]
  connect_bd_net -net m3_1 [get_bd_pins m3] [get_bd_pins or4_0/a] [get_bd_pins or4_1/a] [get_bd_pins or4_2/a] [get_bd_pins or5_0/a]
  connect_bd_net -net or2_0_y [get_bd_pins seg4] [get_bd_pins or2_0/y]
  connect_bd_net -net or3_0_y [get_bd_pins seg1] [get_bd_pins or3_0/y]
  connect_bd_net -net or3_1_y [get_bd_pins seg2] [get_bd_pins or3_1/y]
  connect_bd_net -net or4_0_y [get_bd_pins seg0] [get_bd_pins or4_0/y]
  connect_bd_net -net or4_1_y [get_bd_pins seg5] [get_bd_pins or4_1/y]
  connect_bd_net -net or4_2_y [get_bd_pins seg6] [get_bd_pins or4_2/y]
  connect_bd_net -net or5_0_y [get_bd_pins seg3] [get_bd_pins or5_0/y]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: const_gen
proc create_hier_cell_const_gen { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_msg_id "BD_TCL-102" "ERROR" "create_hier_cell_const_gen() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins

  # Create pins
  create_bd_pin -dir O const0
  create_bd_pin -dir O const1
  create_bd_pin -dir I in_ref

  # Create instance: and2_const0, and set properties
  set and2_const0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_const0 ]

  # Create instance: inv_ref, and set properties
  set inv_ref [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_ref ]

  # Create instance: or2_const1, and set properties
  set or2_const1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 or2_const1 ]

  # Create port connections
  connect_bd_net -net and2_const0_y [get_bd_pins const0] [get_bd_pins and2_const0/y]
  connect_bd_net -net in_ref_1 [get_bd_pins in_ref] [get_bd_pins and2_const0/a] [get_bd_pins inv_ref/a] [get_bd_pins or2_const1/a]
  connect_bd_net -net inv_ref_y [get_bd_pins and2_const0/b] [get_bd_pins inv_ref/y] [get_bd_pins or2_const1/b]
  connect_bd_net -net or2_const1_y [get_bd_pins const1] [get_bd_pins or2_const1/y]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bcd_adder_tens
proc create_hier_cell_bcd_adder_tens { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_msg_id "BD_TCL-102" "ERROR" "create_hier_cell_bcd_adder_tens() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins

  # Create pins
  create_bd_pin -dir I a0
  create_bd_pin -dir I a1
  create_bd_pin -dir I a2
  create_bd_pin -dir I a3
  create_bd_pin -dir I b0
  create_bd_pin -dir I b1
  create_bd_pin -dir I b2
  create_bd_pin -dir I b3
  create_bd_pin -dir I cin
  create_bd_pin -dir I const0
  create_bd_pin -dir I const1
  create_bd_pin -dir O cout
  create_bd_pin -dir O s0
  create_bd_pin -dir O s1
  create_bd_pin -dir O s2
  create_bd_pin -dir O s3

  # Create instance: inv_cout, and set properties
  set inv_cout [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_cout ]

  # Create instance: mux0_and0, and set properties
  set mux0_and0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux0_and0 ]

  # Create instance: mux0_and1, and set properties
  set mux0_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux0_and1 ]

  # Create instance: mux0_or, and set properties
  set mux0_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 mux0_or ]

  # Create instance: mux1_and0, and set properties
  set mux1_and0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux1_and0 ]

  # Create instance: mux1_and1, and set properties
  set mux1_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux1_and1 ]

  # Create instance: mux1_or, and set properties
  set mux1_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 mux1_or ]

  # Create instance: mux2_and0, and set properties
  set mux2_and0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux2_and0 ]

  # Create instance: mux2_and1, and set properties
  set mux2_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux2_and1 ]

  # Create instance: mux2_or, and set properties
  set mux2_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 mux2_or ]

  # Create instance: mux3_and0, and set properties
  set mux3_and0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux3_and0 ]

  # Create instance: mux3_and1, and set properties
  set mux3_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux3_and1 ]

  # Create instance: mux3_or, and set properties
  set mux3_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 mux3_or ]

  # Create instance: or2_cout, and set properties
  set or2_cout [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 or2_cout ]

  # Create instance: rca_add
  create_hier_cell_rca_add_1 $hier_obj rca_add

  # Create instance: rca_plus6
  create_hier_cell_rca_plus6_1 $hier_obj rca_plus6

  # Create port connections
  connect_bd_net -net a0_1 [get_bd_pins a0] [get_bd_pins rca_add/a0]
  connect_bd_net -net a1_1 [get_bd_pins a1] [get_bd_pins rca_add/a1]
  connect_bd_net -net a2_1 [get_bd_pins a2] [get_bd_pins rca_add/a2]
  connect_bd_net -net a3_1 [get_bd_pins a3] [get_bd_pins rca_add/a3]
  connect_bd_net -net b0_1 [get_bd_pins b0] [get_bd_pins rca_add/b0]
  connect_bd_net -net b1_1 [get_bd_pins b1] [get_bd_pins rca_add/b1]
  connect_bd_net -net b2_1 [get_bd_pins b2] [get_bd_pins rca_add/b2]
  connect_bd_net -net b3_1 [get_bd_pins b3] [get_bd_pins rca_add/b3]
  connect_bd_net -net cin_1 [get_bd_pins cin] [get_bd_pins rca_add/cin]
  connect_bd_net -net const0_1 [get_bd_pins const0] [get_bd_pins rca_plus6/b0] [get_bd_pins rca_plus6/b3] [get_bd_pins rca_plus6/cin]
  connect_bd_net -net const1_1 [get_bd_pins const1] [get_bd_pins rca_plus6/b1] [get_bd_pins rca_plus6/b2]
  connect_bd_net -net inv_cout_y [get_bd_pins inv_cout/y] [get_bd_pins mux0_and0/a] [get_bd_pins mux1_and0/a] [get_bd_pins mux2_and0/a] [get_bd_pins mux3_and0/a]
  connect_bd_net -net mux0_and0_y [get_bd_pins mux0_and0/y] [get_bd_pins mux0_or/a]
  connect_bd_net -net mux0_and1_y [get_bd_pins mux0_and1/y] [get_bd_pins mux0_or/b]
  connect_bd_net -net mux0_or_y [get_bd_pins s0] [get_bd_pins mux0_or/y]
  connect_bd_net -net mux1_and0_y [get_bd_pins mux1_and0/y] [get_bd_pins mux1_or/a]
  connect_bd_net -net mux1_and1_y [get_bd_pins mux1_and1/y] [get_bd_pins mux1_or/b]
  connect_bd_net -net mux1_or_y [get_bd_pins s1] [get_bd_pins mux1_or/y]
  connect_bd_net -net mux2_and0_y [get_bd_pins mux2_and0/y] [get_bd_pins mux2_or/a]
  connect_bd_net -net mux2_and1_y [get_bd_pins mux2_and1/y] [get_bd_pins mux2_or/b]
  connect_bd_net -net mux2_or_y [get_bd_pins s2] [get_bd_pins mux2_or/y]
  connect_bd_net -net mux3_and0_y [get_bd_pins mux3_and0/y] [get_bd_pins mux3_or/a]
  connect_bd_net -net mux3_and1_y [get_bd_pins mux3_and1/y] [get_bd_pins mux3_or/b]
  connect_bd_net -net mux3_or_y [get_bd_pins s3] [get_bd_pins mux3_or/y]
  connect_bd_net -net or2_cout_y [get_bd_pins cout] [get_bd_pins inv_cout/a] [get_bd_pins mux0_and1/a] [get_bd_pins mux1_and1/a] [get_bd_pins mux2_and1/a] [get_bd_pins mux3_and1/a] [get_bd_pins or2_cout/y]
  connect_bd_net -net rca_add_cout [get_bd_pins or2_cout/a] [get_bd_pins rca_add/cout]
  connect_bd_net -net rca_add_s0 [get_bd_pins mux0_and0/b] [get_bd_pins rca_add/s0] [get_bd_pins rca_plus6/a0]
  connect_bd_net -net rca_add_s1 [get_bd_pins mux1_and0/b] [get_bd_pins rca_add/s1] [get_bd_pins rca_plus6/a1]
  connect_bd_net -net rca_add_s2 [get_bd_pins mux2_and0/b] [get_bd_pins rca_add/s2] [get_bd_pins rca_plus6/a2]
  connect_bd_net -net rca_add_s3 [get_bd_pins mux3_and0/b] [get_bd_pins rca_add/s3] [get_bd_pins rca_plus6/a3]
  connect_bd_net -net rca_plus6_cout [get_bd_pins or2_cout/b] [get_bd_pins rca_plus6/cout]
  connect_bd_net -net rca_plus6_s0 [get_bd_pins mux0_and1/b] [get_bd_pins rca_plus6/s0]
  connect_bd_net -net rca_plus6_s1 [get_bd_pins mux1_and1/b] [get_bd_pins rca_plus6/s1]
  connect_bd_net -net rca_plus6_s2 [get_bd_pins mux2_and1/b] [get_bd_pins rca_plus6/s2]
  connect_bd_net -net rca_plus6_s3 [get_bd_pins mux3_and1/b] [get_bd_pins rca_plus6/s3]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bcd_adder_ones
proc create_hier_cell_bcd_adder_ones { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_msg_id "BD_TCL-102" "ERROR" "create_hier_cell_bcd_adder_ones() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins

  # Create pins
  create_bd_pin -dir I a0
  create_bd_pin -dir I a1
  create_bd_pin -dir I a2
  create_bd_pin -dir I a3
  create_bd_pin -dir I b0
  create_bd_pin -dir I b1
  create_bd_pin -dir I b2
  create_bd_pin -dir I b3
  create_bd_pin -dir I cin
  create_bd_pin -dir I const0
  create_bd_pin -dir I const1
  create_bd_pin -dir O cout
  create_bd_pin -dir O s0
  create_bd_pin -dir O s1
  create_bd_pin -dir O s2
  create_bd_pin -dir O s3

  # Create instance: inv_cout, and set properties
  set inv_cout [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_cout ]

  # Create instance: mux0_and0, and set properties
  set mux0_and0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux0_and0 ]

  # Create instance: mux0_and1, and set properties
  set mux0_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux0_and1 ]

  # Create instance: mux0_or, and set properties
  set mux0_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 mux0_or ]

  # Create instance: mux1_and0, and set properties
  set mux1_and0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux1_and0 ]

  # Create instance: mux1_and1, and set properties
  set mux1_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux1_and1 ]

  # Create instance: mux1_or, and set properties
  set mux1_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 mux1_or ]

  # Create instance: mux2_and0, and set properties
  set mux2_and0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux2_and0 ]

  # Create instance: mux2_and1, and set properties
  set mux2_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux2_and1 ]

  # Create instance: mux2_or, and set properties
  set mux2_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 mux2_or ]

  # Create instance: mux3_and0, and set properties
  set mux3_and0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux3_and0 ]

  # Create instance: mux3_and1, and set properties
  set mux3_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux3_and1 ]

  # Create instance: mux3_or, and set properties
  set mux3_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 mux3_or ]

  # Create instance: or2_cout, and set properties
  set or2_cout [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 or2_cout ]

  # Create instance: rca_add
  create_hier_cell_rca_add $hier_obj rca_add

  # Create instance: rca_plus6
  create_hier_cell_rca_plus6 $hier_obj rca_plus6

  # Create port connections
  connect_bd_net -net a0_1 [get_bd_pins a0] [get_bd_pins rca_add/a0]
  connect_bd_net -net a1_1 [get_bd_pins a1] [get_bd_pins rca_add/a1]
  connect_bd_net -net a2_1 [get_bd_pins a2] [get_bd_pins rca_add/a2]
  connect_bd_net -net a3_1 [get_bd_pins a3] [get_bd_pins rca_add/a3]
  connect_bd_net -net b0_1 [get_bd_pins b0] [get_bd_pins rca_add/b0]
  connect_bd_net -net b1_1 [get_bd_pins b1] [get_bd_pins rca_add/b1]
  connect_bd_net -net b2_1 [get_bd_pins b2] [get_bd_pins rca_add/b2]
  connect_bd_net -net b3_1 [get_bd_pins b3] [get_bd_pins rca_add/b3]
  connect_bd_net -net cin_1 [get_bd_pins cin] [get_bd_pins rca_add/cin]
  connect_bd_net -net const0_1 [get_bd_pins const0] [get_bd_pins rca_plus6/b0] [get_bd_pins rca_plus6/b3] [get_bd_pins rca_plus6/cin]
  connect_bd_net -net const1_1 [get_bd_pins const1] [get_bd_pins rca_plus6/b1] [get_bd_pins rca_plus6/b2]
  connect_bd_net -net inv_cout_y [get_bd_pins inv_cout/y] [get_bd_pins mux0_and0/a] [get_bd_pins mux1_and0/a] [get_bd_pins mux2_and0/a] [get_bd_pins mux3_and0/a]
  connect_bd_net -net mux0_and0_y [get_bd_pins mux0_and0/y] [get_bd_pins mux0_or/a]
  connect_bd_net -net mux0_and1_y [get_bd_pins mux0_and1/y] [get_bd_pins mux0_or/b]
  connect_bd_net -net mux0_or_y [get_bd_pins s0] [get_bd_pins mux0_or/y]
  connect_bd_net -net mux1_and0_y [get_bd_pins mux1_and0/y] [get_bd_pins mux1_or/a]
  connect_bd_net -net mux1_and1_y [get_bd_pins mux1_and1/y] [get_bd_pins mux1_or/b]
  connect_bd_net -net mux1_or_y [get_bd_pins s1] [get_bd_pins mux1_or/y]
  connect_bd_net -net mux2_and0_y [get_bd_pins mux2_and0/y] [get_bd_pins mux2_or/a]
  connect_bd_net -net mux2_and1_y [get_bd_pins mux2_and1/y] [get_bd_pins mux2_or/b]
  connect_bd_net -net mux2_or_y [get_bd_pins s2] [get_bd_pins mux2_or/y]
  connect_bd_net -net mux3_and0_y [get_bd_pins mux3_and0/y] [get_bd_pins mux3_or/a]
  connect_bd_net -net mux3_and1_y [get_bd_pins mux3_and1/y] [get_bd_pins mux3_or/b]
  connect_bd_net -net mux3_or_y [get_bd_pins s3] [get_bd_pins mux3_or/y]
  connect_bd_net -net or2_cout_y [get_bd_pins cout] [get_bd_pins inv_cout/a] [get_bd_pins mux0_and1/a] [get_bd_pins mux1_and1/a] [get_bd_pins mux2_and1/a] [get_bd_pins mux3_and1/a] [get_bd_pins or2_cout/y]
  connect_bd_net -net rca_add_cout [get_bd_pins or2_cout/a] [get_bd_pins rca_add/cout]
  connect_bd_net -net rca_add_s0 [get_bd_pins mux0_and0/b] [get_bd_pins rca_add/s0] [get_bd_pins rca_plus6/a0]
  connect_bd_net -net rca_add_s1 [get_bd_pins mux1_and0/b] [get_bd_pins rca_add/s1] [get_bd_pins rca_plus6/a1]
  connect_bd_net -net rca_add_s2 [get_bd_pins mux2_and0/b] [get_bd_pins rca_add/s2] [get_bd_pins rca_plus6/a2]
  connect_bd_net -net rca_add_s3 [get_bd_pins mux3_and0/b] [get_bd_pins rca_add/s3] [get_bd_pins rca_plus6/a3]
  connect_bd_net -net rca_plus6_cout [get_bd_pins or2_cout/b] [get_bd_pins rca_plus6/cout]
  connect_bd_net -net rca_plus6_s0 [get_bd_pins mux0_and1/b] [get_bd_pins rca_plus6/s0]
  connect_bd_net -net rca_plus6_s1 [get_bd_pins mux1_and1/b] [get_bd_pins rca_plus6/s1]
  connect_bd_net -net rca_plus6_s2 [get_bd_pins mux2_and1/b] [get_bd_pins rca_plus6/s2]
  connect_bd_net -net rca_plus6_s3 [get_bd_pins mux3_and1/b] [get_bd_pins rca_plus6/s3]

  # Restore current instance
  current_bd_instance $oldCurInst
}


# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports

  # Create ports
  set d0_0 [ create_bd_port -dir O d0_0 ]
  set d0_1 [ create_bd_port -dir O d0_1 ]
  set d0_2 [ create_bd_port -dir O d0_2 ]
  set d0_3 [ create_bd_port -dir O d0_3 ]
  set d0_4 [ create_bd_port -dir O d0_4 ]
  set d0_5 [ create_bd_port -dir O d0_5 ]
  set d0_6 [ create_bd_port -dir O d0_6 ]
  set d1_0 [ create_bd_port -dir O d1_0 ]
  set d1_1 [ create_bd_port -dir O d1_1 ]
  set d1_2 [ create_bd_port -dir O d1_2 ]
  set d1_3 [ create_bd_port -dir O d1_3 ]
  set d1_4 [ create_bd_port -dir O d1_4 ]
  set d1_5 [ create_bd_port -dir O d1_5 ]
  set d1_6 [ create_bd_port -dir O d1_6 ]
  set led_hundred [ create_bd_port -dir O led_hundred ]
  set seg_d0 [ create_bd_port -dir O seg_d0 ]
  set seg_d1 [ create_bd_port -dir O seg_d1 ]
  set sw0 [ create_bd_port -dir I sw0 ]
  set sw1 [ create_bd_port -dir I sw1 ]
  set sw2 [ create_bd_port -dir I sw2 ]
  set sw3 [ create_bd_port -dir I sw3 ]
  set sw4 [ create_bd_port -dir I sw4 ]
  set sw5 [ create_bd_port -dir I sw5 ]
  set sw6 [ create_bd_port -dir I sw6 ]
  set sw7 [ create_bd_port -dir I sw7 ]
  set sw8 [ create_bd_port -dir I sw8 ]
  set sw9 [ create_bd_port -dir I sw9 ]
  set sw10 [ create_bd_port -dir I sw10 ]
  set sw11 [ create_bd_port -dir I sw11 ]
  set sw12 [ create_bd_port -dir I sw12 ]
  set sw13 [ create_bd_port -dir I sw13 ]
  set sw14 [ create_bd_port -dir I sw14 ]
  set sw15 [ create_bd_port -dir I sw15 ]

  # Create instance: bcd_adder_ones
  create_hier_cell_bcd_adder_ones [current_bd_instance .] bcd_adder_ones

  # Create instance: bcd_adder_tens
  create_hier_cell_bcd_adder_tens [current_bd_instance .] bcd_adder_tens

  # Create instance: const_gen
  create_hier_cell_const_gen [current_bd_instance .] const_gen

  # Create instance: seg7_dec_ones
  create_hier_cell_seg7_dec_ones [current_bd_instance .] seg7_dec_ones

  # Create instance: seg7_dec_tens
  create_hier_cell_seg7_dec_tens [current_bd_instance .] seg7_dec_tens

  # Create port connections
  connect_bd_net -net bcd_adder_ones_cout [get_bd_pins bcd_adder_ones/cout] [get_bd_pins bcd_adder_tens/cin]
  connect_bd_net -net bcd_adder_ones_s0 [get_bd_pins bcd_adder_ones/s0] [get_bd_pins seg7_dec_ones/m0]
  connect_bd_net -net bcd_adder_ones_s1 [get_bd_pins bcd_adder_ones/s1] [get_bd_pins seg7_dec_ones/m1]
  connect_bd_net -net bcd_adder_ones_s2 [get_bd_pins bcd_adder_ones/s2] [get_bd_pins seg7_dec_ones/m2]
  connect_bd_net -net bcd_adder_ones_s3 [get_bd_pins bcd_adder_ones/s3] [get_bd_pins seg7_dec_ones/m3]
  connect_bd_net -net bcd_adder_tens_cout [get_bd_ports led_hundred] [get_bd_pins bcd_adder_tens/cout]
  connect_bd_net -net bcd_adder_tens_s0 [get_bd_pins bcd_adder_tens/s0] [get_bd_pins seg7_dec_tens/m0]
  connect_bd_net -net bcd_adder_tens_s1 [get_bd_pins bcd_adder_tens/s1] [get_bd_pins seg7_dec_tens/m1]
  connect_bd_net -net bcd_adder_tens_s2 [get_bd_pins bcd_adder_tens/s2] [get_bd_pins seg7_dec_tens/m2]
  connect_bd_net -net bcd_adder_tens_s3 [get_bd_pins bcd_adder_tens/s3] [get_bd_pins seg7_dec_tens/m3]
  connect_bd_net -net const_gen_const0 [get_bd_pins bcd_adder_ones/cin] [get_bd_pins bcd_adder_ones/const0] [get_bd_pins bcd_adder_tens/const0] [get_bd_pins const_gen/const0]
  connect_bd_net -net const_gen_const1 [get_bd_ports seg_d0] [get_bd_ports seg_d1] [get_bd_pins bcd_adder_ones/const1] [get_bd_pins bcd_adder_tens/const1] [get_bd_pins const_gen/const1]
  connect_bd_net -net seg7_dec_ones_seg0 [get_bd_ports d0_0] [get_bd_pins seg7_dec_ones/seg0]
  connect_bd_net -net seg7_dec_ones_seg1 [get_bd_ports d0_1] [get_bd_pins seg7_dec_ones/seg1]
  connect_bd_net -net seg7_dec_ones_seg2 [get_bd_ports d0_2] [get_bd_pins seg7_dec_ones/seg2]
  connect_bd_net -net seg7_dec_ones_seg3 [get_bd_ports d0_3] [get_bd_pins seg7_dec_ones/seg3]
  connect_bd_net -net seg7_dec_ones_seg4 [get_bd_ports d0_4] [get_bd_pins seg7_dec_ones/seg4]
  connect_bd_net -net seg7_dec_ones_seg5 [get_bd_ports d0_5] [get_bd_pins seg7_dec_ones/seg5]
  connect_bd_net -net seg7_dec_ones_seg6 [get_bd_ports d0_6] [get_bd_pins seg7_dec_ones/seg6]
  connect_bd_net -net seg7_dec_tens_seg0 [get_bd_ports d1_0] [get_bd_pins seg7_dec_tens/seg0]
  connect_bd_net -net seg7_dec_tens_seg1 [get_bd_ports d1_1] [get_bd_pins seg7_dec_tens/seg1]
  connect_bd_net -net seg7_dec_tens_seg2 [get_bd_ports d1_2] [get_bd_pins seg7_dec_tens/seg2]
  connect_bd_net -net seg7_dec_tens_seg3 [get_bd_ports d1_3] [get_bd_pins seg7_dec_tens/seg3]
  connect_bd_net -net seg7_dec_tens_seg4 [get_bd_ports d1_4] [get_bd_pins seg7_dec_tens/seg4]
  connect_bd_net -net seg7_dec_tens_seg5 [get_bd_ports d1_5] [get_bd_pins seg7_dec_tens/seg5]
  connect_bd_net -net seg7_dec_tens_seg6 [get_bd_ports d1_6] [get_bd_pins seg7_dec_tens/seg6]
  connect_bd_net -net sw0_1 [get_bd_ports sw0] [get_bd_pins bcd_adder_ones/a0] [get_bd_pins const_gen/in_ref]
  connect_bd_net -net sw10_1 [get_bd_ports sw10] [get_bd_pins bcd_adder_ones/b2]
  connect_bd_net -net sw11_1 [get_bd_ports sw11] [get_bd_pins bcd_adder_ones/b3]
  connect_bd_net -net sw12_1 [get_bd_ports sw12] [get_bd_pins bcd_adder_tens/b0]
  connect_bd_net -net sw13_1 [get_bd_ports sw13] [get_bd_pins bcd_adder_tens/b1]
  connect_bd_net -net sw14_1 [get_bd_ports sw14] [get_bd_pins bcd_adder_tens/b2]
  connect_bd_net -net sw15_1 [get_bd_ports sw15] [get_bd_pins bcd_adder_tens/b3]
  connect_bd_net -net sw1_1 [get_bd_ports sw1] [get_bd_pins bcd_adder_ones/a1]
  connect_bd_net -net sw2_1 [get_bd_ports sw2] [get_bd_pins bcd_adder_ones/a2]
  connect_bd_net -net sw3_1 [get_bd_ports sw3] [get_bd_pins bcd_adder_ones/a3]
  connect_bd_net -net sw4_1 [get_bd_ports sw4] [get_bd_pins bcd_adder_tens/a0]
  connect_bd_net -net sw5_1 [get_bd_ports sw5] [get_bd_pins bcd_adder_tens/a1]
  connect_bd_net -net sw6_1 [get_bd_ports sw6] [get_bd_pins bcd_adder_tens/a2]
  connect_bd_net -net sw7_1 [get_bd_ports sw7] [get_bd_pins bcd_adder_tens/a3]
  connect_bd_net -net sw8_1 [get_bd_ports sw8] [get_bd_pins bcd_adder_ones/b0]
  connect_bd_net -net sw9_1 [get_bd_ports sw9] [get_bd_pins bcd_adder_ones/b1]

  # Create address segments


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


