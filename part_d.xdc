# ==============================================================================
# Lab 3 - Part d: 2-Digit BCD Adder Pin Constraints (EGO1, derived from lab0.xdc)
# ==============================================================================

# BCD1_0 (1st number Ones digit, 0~9): Sw(0-3) -> board sw0~sw3 (Right to Left)
set_property -dict {PACKAGE_PIN R1 IOSTANDARD LVCMOS33} [get_ports {sw0}]
set_property -dict {PACKAGE_PIN N4 IOSTANDARD LVCMOS33} [get_ports {sw1}]
set_property -dict {PACKAGE_PIN M4 IOSTANDARD LVCMOS33} [get_ports {sw2}]
set_property -dict {PACKAGE_PIN R2 IOSTANDARD LVCMOS33} [get_ports {sw3}]

# BCD1_1 (1st number Tens digit, 0~9): Sw(4-7) -> board sw4~sw7 (Right to Left)
set_property -dict {PACKAGE_PIN P2 IOSTANDARD LVCMOS33} [get_ports {sw4}]
set_property -dict {PACKAGE_PIN P3 IOSTANDARD LVCMOS33} [get_ports {sw5}]
set_property -dict {PACKAGE_PIN P4 IOSTANDARD LVCMOS33} [get_ports {sw6}]
set_property -dict {PACKAGE_PIN P5 IOSTANDARD LVCMOS33} [get_ports {sw7}]

# BCD2_0 (2nd number Ones digit, 0~9): Sw(8-11) -> board dip_sw[0..3] (Right to Left)
set_property -dict {PACKAGE_PIN T5 IOSTANDARD LVCMOS33} [get_ports {sw8}]
set_property -dict {PACKAGE_PIN T3 IOSTANDARD LVCMOS33} [get_ports {sw9}]
set_property -dict {PACKAGE_PIN R3 IOSTANDARD LVCMOS33} [get_ports {sw10}]
set_property -dict {PACKAGE_PIN V4 IOSTANDARD LVCMOS33} [get_ports {sw11}]

# BCD2_1 (2nd number Tens digit, 0~9): Sw(12-15) -> board dip_sw[4..7] (Right to Left)
set_property -dict {PACKAGE_PIN V5 IOSTANDARD LVCMOS33} [get_ports {sw12}]
set_property -dict {PACKAGE_PIN V2 IOSTANDARD LVCMOS33} [get_ports {sw13}]
set_property -dict {PACKAGE_PIN U2 IOSTANDARD LVCMOS33} [get_ports {sw14}]
set_property -dict {PACKAGE_PIN U3 IOSTANDARD LVCMOS33} [get_ports {sw15}]

# HEX1 Tens digit d1 (0~9, Left 7-seg group segment2[0..6]: a~g, Active High)
set_property -dict {PACKAGE_PIN B4 IOSTANDARD LVCMOS33} [get_ports {d1_0}]
set_property -dict {PACKAGE_PIN A4 IOSTANDARD LVCMOS33} [get_ports {d1_1}]
set_property -dict {PACKAGE_PIN A3 IOSTANDARD LVCMOS33} [get_ports {d1_2}]
set_property -dict {PACKAGE_PIN B1 IOSTANDARD LVCMOS33} [get_ports {d1_3}]
set_property -dict {PACKAGE_PIN A1 IOSTANDARD LVCMOS33} [get_ports {d1_4}]
set_property -dict {PACKAGE_PIN B3 IOSTANDARD LVCMOS33} [get_ports {d1_5}]
set_property -dict {PACKAGE_PIN B2 IOSTANDARD LVCMOS33} [get_ports {d1_6}]

# HEX0 Ones digit d0 (0~9, Right 7-seg group segment1[0..6]: a~g, Active High)
set_property -dict {PACKAGE_PIN D4 IOSTANDARD LVCMOS33} [get_ports {d0_0}]
set_property -dict {PACKAGE_PIN E3 IOSTANDARD LVCMOS33} [get_ports {d0_1}]
set_property -dict {PACKAGE_PIN D3 IOSTANDARD LVCMOS33} [get_ports {d0_2}]
set_property -dict {PACKAGE_PIN F4 IOSTANDARD LVCMOS33} [get_ports {d0_3}]
set_property -dict {PACKAGE_PIN F3 IOSTANDARD LVCMOS33} [get_ports {d0_4}]
set_property -dict {PACKAGE_PIN E2 IOSTANDARD LVCMOS33} [get_ports {d0_5}]
set_property -dict {PACKAGE_PIN D2 IOSTANDARD LVCMOS33} [get_ports {d0_6}]

# 7-seg Digit Enables (Active High: seg4 = H1 for HEX1, seg0 = G6 for HEX0)
set_property -dict {PACKAGE_PIN H1 IOSTANDARD LVCMOS33} [get_ports {seg_d1}]
set_property -dict {PACKAGE_PIN G6 IOSTANDARD LVCMOS33} [get_ports {seg_d0}]

# Hundreds digit output (0 or 1, LED output: LD1_0 = K3, Active High)
set_property -dict {PACKAGE_PIN K3 IOSTANDARD LVCMOS33} [get_ports {led_hundred}]
